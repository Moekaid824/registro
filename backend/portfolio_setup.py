"""Bootstrap a NEW portfolio database. Refuse existing unrelated app tables."""
import os
from pathlib import Path
from urllib.parse import urlsplit

import psycopg

from seed_demo_events import add


def setup():
    url = os.environ["DATABASE_URL"]
    if os.getenv("RENDER"):
        database = urlsplit(url)
        ref = urlsplit(os.environ["SUPABASE_URL"]).hostname.split(".")[0]
        if (database.username != "postgres." + ref or database.port != 6543
                or not (database.hostname or "").endswith(".pooler.supabase.com")):
            raise RuntimeError("Use the matching Supabase shared Transaction pooler URI on port 6543.")
    with psycopg.connect(url, sslmode=os.getenv("DATABASE_SSLMODE", "require"),
                         prepare_threshold=None, autocommit=True, connect_timeout=12) as db:
        marker = db.execute("SELECT to_regclass('public.registro_portfolio')").fetchone()[0]
        if not marker:
            if db.execute("""SELECT count(*) FROM information_schema.tables
                         WHERE table_schema='public' AND table_name IN ('users','events','registrations')""").fetchone()[0]:
                raise RuntimeError("Existing Registro tables found. Use a fresh Supabase project.")
            schema = Path(__file__).with_name("database").joinpath("schema.sql").read_text()
            if not schema.strip().endswith("COMMIT;"):
                raise RuntimeError("Unexpected schema structure")
            db.execute(schema.rsplit("COMMIT;", 1)[0] + """
                CREATE TABLE public.registro_portfolio (version integer primary key);
                ALTER TABLE public.registro_portfolio ENABLE ROW LEVEL SECURITY;
                INSERT INTO public.registro_portfolio VALUES (1);
                COMMIT;
            """)
        if not db.execute("SELECT EXISTS (SELECT 1 FROM public.events WHERE status='Published' AND start_datetime > now())").fetchone()[0]:
            add()
        print("Registro portfolio database ready.")


if __name__ == "__main__":
    setup()
