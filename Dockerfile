FROM python:3.9-slim  AS build

WORKDIR /python

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt 

FROM python:3.12-slim

COPY  --from=build /usr/local/lib/python3.9/site-packages  /usr/local/lib/python3.9/site-packages

COPY . .

EXPOSE 5000

CMD ["python", "app.py"]

