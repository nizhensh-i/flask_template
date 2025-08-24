from . import api
from ..models import User
from .. import db
from ..utils.response import success
from .. import logger

# 日志
log = logger.get_logger()

@api.route('/users/<int:id>')
def get_user(id):
    log.info(f"获取用户信息: id={id}")
    user = User.query.get_or_404(id)
    return success(data=user.to_json())



