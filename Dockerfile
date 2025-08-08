FROM python:3.7-alpine
WORKDIR /code
ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=80
ENV CUSTOM_HEADER='My Default Containerized Webapp'
ENV BG_COLOR=white
ENV FONT_COLOR=black
ENV CUSTOM_PHOTO='https://cdn.pixabay.com/photo/2016/11/21/16/27/laptop-1846277_640.jpg'
RUN apk add --no-cache gcc musl-dev linux-headers
COPY requirements.txt requirements.txt
RUN pip install -r requirements.txt
RUN apk add --no-cache curl
EXPOSE 80
COPY . .
CMD ["flask", "run"]