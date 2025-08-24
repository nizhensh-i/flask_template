FROM python:3.12-alpine

# 改为项目入口的py文件
ENV FLASK_APP=xxxx.py
# 设置环境为生产环境
ENV FLASK_CONFIG=docker
# 时区
ENV TZ="Asia/Shanghai"

RUN adduser -D flasky
USER flasky

WORKDIR /home/flasky

COPY requirements requirements
RUN python -m venv venv
RUN venv/bin/pip install -i http://mirrors.aliyun.com/pypi/simple/ --trusted-host mirrors.aliyun.com -r requirements/docker.txt

COPY app app
COPY migrations migrations

# 拷贝项目入口文件、配置文件和启动脚本
COPY flasky.py config.py boot.sh ./

# 赋予启动脚本可执行权限
RUN chmod +x boot.sh

EXPOSE 5000
ENTRYPOINT ["./boot.sh"]
