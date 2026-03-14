import sqlite3

def migrate():
    conn = sqlite3.connect('carpool.db')
    cursor = conn.cursor()
    
    # Add phone_number and role
    try:
        cursor.execute("ALTER TABLE users ADD COLUMN phone_number VARCHAR")
        cursor.execute("ALTER TABLE users ADD COLUMN role VARCHAR DEFAULT 'passenger'")
    except sqlite3.OperationalError as e:
        print("Columns may already exist:", e)
        
    conn.commit()
    conn.close()
    
if __name__ == '__main__':
    migrate()
