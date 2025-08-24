from flask import Flask
from flask_cors import CORS
from flask_sqlalchemy import SQLAlchemy
from flask_redis import FlaskRedis
from config import config
from .utils.logger import Logger
import os



db = SQLAlchemy()
redis = FlaskRedis()
logger = Logger()

def create_app(config_name):
    app = Flask(__name__)

    # 跨域
    CORS(app)

    # 读取配置
    app.config.from_object(config[config_name])
    config[config_name].init_app(app)


    db.init_app(app)
    redis.init_app(app, decode_responses=True)
    logger.init_app(app)
  

    from .auth import auth as auth_blueprint
    app.register_blueprint(auth_blueprint, url_prefix='/auth')


    return app
