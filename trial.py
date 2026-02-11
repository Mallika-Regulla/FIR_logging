import mysql.connector
import schedule
import time

# Local MySQL configuration
LOCAL_DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': 'mallika1026',
    'database': 'fir_system'
}

# Cloud SQL (Public IP Connection)
CLOUD_DB_CONFIG = {
    'host': '152.58.249.196',
    'user': 'root',
    'password': 'gwace',
    'database': 'fir_system'
}

def sync_data():
    print("\U0001F501 Starting FIR sync...")
    try:
        # Connect to local database
        local_conn = mysql.connector.connect(**LOCAL_DB_CONFIG)
        local_cursor = local_conn.cursor(dictionary=True)

        # Fetch unsynced FIRs
        local_cursor.execute("""
            SELECT * FROM firs WHERE synced = 0
        """)
        firs = local_cursor.fetchall()

        if firs:
            # Connect to Cloud SQL
            cloud_conn = mysql.connector.connect(**CLOUD_DB_CONFIG)
            cloud_cursor = cloud_conn.cursor()

            for fir in firs:
                # Insert into Cloud DB
                cloud_cursor.execute("""
                    INSERT INTO firs (fir_id, user_id, title, description, audio_filename, officer_id, date_reported, status)
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    fir['fir_id'], fir['user_id'], fir['title'], fir['description'],
                    fir['audio_filename'], fir['officer_id'], fir['date_reported'], fir['status']
                ))

                # Mark FIR as synced in local DB
                local_cursor.execute(
                    "UPDATE firs SET synced = 1 WHERE fir_id = %s", (fir['fir_id'],)
                )

            cloud_conn.commit()
            local_conn.commit()

            cloud_cursor.close()
            cloud_conn.close()

            print(f"\u2705 Synced {len(firs)} FIR(s) successfully.")
        else:
            print("\u2705 No new FIRs to sync.")

        local_cursor.close()
        local_conn.close()

    except Exception as e:
        print(f"\u274C Error during sync: {e}")

# Run every 1 minute
schedule.every(1).minutes.do(sync_data)

if __name__ == "__main__":
    print("\U0001F4C5 Starting FIR sync scheduler...")
    while True:
        schedule.run_pending()
        time.sleep(1)
