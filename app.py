import os
from flask import Flask, render_template, request, redirect, send_from_directory
from werkzeug.utils import secure_filename
import mysql.connector
from googleapiclient.discovery import build
from google.oauth2 import service_account
import subprocess

app = Flask(__name__)
app.config['UPLOAD_FOLDER'] = 'static/audio'
os.makedirs(app.config['UPLOAD_FOLDER'], exist_ok=True)

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="mallika1026",
    database="fir_system"
)


cursor = db.cursor()

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/log_fir', methods=['GET', 'POST'])
def log_fir():
    if request.method == 'POST':
        name = request.form['name']
        email = request.form['email']
        phone = request.form['phone']
        title = request.form['title']
        description = request.form['description']
        officer_id = request.form['officer_id']
        audio_file = request.files['audio']

        cursor.execute("SELECT user_id FROM users WHERE email = %s", (email,))
        user = cursor.fetchone()

        if user:
            user_id = user[0]
        else:
            cursor.execute("INSERT INTO users (name, email, phone) VALUES (%s, %s, %s)", (name, email, phone))
            db.commit()
            user_id = cursor.lastrowid

        audio_filename = None
        if audio_file:
            audio_filename = secure_filename(audio_file.filename)
            audio_path = os.path.join(app.config['UPLOAD_FOLDER'], audio_filename)
            audio_file.save(audio_path)

        cursor.execute("""
            INSERT INTO firs (user_id, title, description, audio_filename, officer_id)
            VALUES (%s, %s, %s, %s, %s)
        """, (user_id, title, description, audio_filename, officer_id))
        db.commit()

        return redirect('/dashboard')

    cursor.execute("SELECT officer_id, name FROM officers")
    officers = cursor.fetchall()
    return render_template('log_fir.html', officers=officers)

@app.route('/dashboard')
def dashboard():
    cursor.execute("""
        SELECT f.fir_id, u.name, u.email, f.title, f.description,
               f.audio_filename, f.date_reported, f.status,
               o.name, o.rank
        FROM firs f
        JOIN users u ON f.user_id = u.user_id
        LEFT JOIN officers o ON f.officer_id = o.officer_id
        ORDER BY f.date_reported DESC
    """)
    firs = cursor.fetchall()
    return render_template('dashboard.html', firs=firs)

@app.route('/audio/<filename>')
def get_audio(filename):
    return send_from_directory(app.config['UPLOAD_FOLDER'], filename)

import subprocess

@app.route('/upload', methods=['POST'])
def upload_to_gcs():
    try:
        # Full paths to executables (update these based on your system)
        mysqldump_path = r"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqldump.exe"
        gsutil_path = r"C:\Users\Lenovo\AppData\Local\Google\Cloud SDK\google-cloud-sdk\bin\gsutil.cmd"

        db_name = "fir_system"
        db_user = "root"
        db_password = "mallika1026"
        dump_file = "fir_system_backup.sql"
        bucket_name = "fir-system-backup-bucket"
        bucket_path = f"gs://{bucket_name}/{dump_file}"

        # Dump DB
        dump_cmd = [
            mysqldump_path,
            f"--user={db_user}",
            f"--password={db_password}",
            db_name
        ]

        with open(dump_file, "w") as f:
            subprocess.run(dump_cmd, stdout=f, check=True)

        # Upload to GCS
        upload_cmd = [gsutil_path, "cp", dump_file, bucket_path]
        subprocess.run(upload_cmd, check=True)

        # ✅ Call Cloud SQL import AFTER successful upload
        import_sql_from_gcs()

        return "✅ Upload and Import to Cloud SQL completed successfully."

    except subprocess.CalledProcessError as e:
        return f"❌ Error during backup or upload: {e}"

    except Exception as e:
        return f"❌ Unexpected error: {str(e)}"


def import_sql_from_gcs():
    project_id = "gwace-455914"
    instance_id = "my-instance"  # Replace with your actual Cloud SQL instance ID
    database_name = "fir_system"
    bucket_file_uri = "gs://fir-system-backup-bucket/fir_system_backup.sql"
    credentials_path = r"C:/Users/Lenovo/FIR_LOG/service-account.json"

    try:
        credentials = service_account.Credentials.from_service_account_file(
            credentials_path,
            scopes=["https://www.googleapis.com/auth/cloud-platform"]
        )

        service = build("sqladmin", "v1beta4", credentials=credentials)

        request_body = {
            "importContext": {
                "kind": "sql#importContext",
                "fileType": "SQL",
                "uri": bucket_file_uri,
                "database": database_name
            }
        }

        response = service.instances().import_(
            project=project_id,
            instance=instance_id,
            body=request_body
        ).execute()

        print(f"✅ Import started successfully: Operation ID {response.get('name')}")
    except Exception as e:
        print(f"❌ Failed to import into Cloud SQL: {str(e)}")

if __name__ == '__main__':
    app.run(debug=True)