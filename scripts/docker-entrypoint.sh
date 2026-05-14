#!/bin/sh
set -e

python - <<'PY'
from app import create_app, db
from app.models import User

app = create_app()
with app.app_context():
    db.create_all()
    if not User.query.first():
        import seed
PY

exec "$@"
