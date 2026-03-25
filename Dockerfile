FROM python:3.9 AS build
WORKDIR /app
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt -f https://download.pytorch.org/whl/torch_stable.html \
    && python -m nltk.downloader punkt

FROM python:3.9-slim
WORKDIR /app
COPY --from=build /root/.local /root/.local
COPY --from=build /root/nltk_data /root/nltk_data
ENV PATH=/root/.local/bin:$PATH
ENV PYTHONPATH=/root/.local/lib/python3.9/site-packages
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]