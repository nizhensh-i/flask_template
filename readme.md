# 这是一个Flask后端的项目模版
- 代码的存放结构层级
- 包括连接mysql,redis数据库
- 含有日志模块
- 配置环境变量
- 使用pytest单元测试
- 配置github action自动化单元测试
- 打包docker镜像部署至云服务器
- 常见的flask忽略文件配置 .gitignore文件



# 怎么使用它？
1.克隆到本地
2.在对应的文件下中编写相关的代码即可
- Flask应用一般保存在名为app的包中
- 数据库迁移脚本保存在migrations文件夹中
- 单元测试在tests包中编写
- 项目的依赖包及其精确的版本号保存在requirements文件夹中
- 项目打包成docker镜像和上传至云服务器的脚本在deploy文件夹中
- 代码运行生成的日志保存在logs文件夹中
- 应用实例在顶级目录中的flasky.py模块中定义
- 开发、测试、生产环境要使用不同的配置，在config.py模块中定义
- .github/workflows/python-test.yaml每次push时都会自动运行tests文件夹中的测试







