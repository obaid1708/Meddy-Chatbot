FROM python:3.9 

WORKDIR /python

COPY . .
RUN pip install --no-cache-dir -r requirements.txt -f https://download.pytorch.org/whl/torch_stable.html  && python -m nltk.downloader punkt

# FROM python:3.9-slim

# COPY  --from=build /usr/local/lib/python3.9/site-packages  /usr/local/lib/python3.9/site-packages

# COPY . .

EXPOSE 5000

CMD ["python", "app.py"]

