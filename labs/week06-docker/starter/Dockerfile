# FROM: الـ base image اللي بنبني عليه
FROM python:3-slim
# WORKDIR: المجلد اللي باقي الأوامر هتشتغل فيه جوه الـ image
WORKDIR /app
# COPY: انسخ الكود من الـ build context للـ image
COPY app.py .
# EXPOSE: توثيق بس للـ port. النشر الفعلي بيحصل بـ -p في docker run
EXPOSE 8080
# CMD: الأمر اللي بيشتغل لما الـ container يبدأ
CMD ["python", "app.py"]
