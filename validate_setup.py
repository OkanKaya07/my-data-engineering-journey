"""Check the learning environment without cloud credentials."""
import sys

def validate_setup():
    """Import the local database, plotting and notebook packages and check SELECT 42."""
    import duckdb, pandas, numpy, matplotlib, nbformat, nbclient
    with duckdb.connect(':memory:') as connection:
        assert connection.execute('SELECT 42').fetchone() == (42,)
    print('Python:', sys.executable)
    print('DuckDB:', duckdb.__version__)
    print('PASS: SQL, plotting and notebook imports')

if __name__ == '__main__':
    validate_setup()
