# Bonus Challenge: Persist a SQLite Database

Use your old nestjs project with SQLite to create a volume that persists the database.

1. Create a volume:

`docker volume create sqlite-data`

2. Run your nestjs app with the volume:

```
   docker run --name name \
     -v sqlite-data:/sql-directory \
     -p 3000:3000 \
     your-nestjs-image
```
