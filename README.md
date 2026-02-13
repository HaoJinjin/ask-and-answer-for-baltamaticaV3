<a href="https://answer.apache.org">
    <img alt="logo" src="docs/img/logo.svg" height="99px">
</a>



# 启动前端
cd ./ui
这里需要先打包一下
## install和build为前置工作，完成后后续无需重复(必须先install，再build)
pnpm install
pnpm build

pnpm start

# 配置数据库&yaml配置
1、在answer-data\conf\config.yaml里面配置你的数据库名称和密码
2、添加数据库文件，使用navicat

# 在ui\src\plugins种添加文件index.ts,因为其他项目需要它（添加后记得重启一下前端）
添加内容：export default null;



# 启动后端

## 报错提醒：
(base) C:\Users\22390\Desktop\whq_projects\ask-and-answer-for-baltamaticaV3\ui>go run cmd/answer/main.go run -C ./answer-data
GetFileAttributesEx cmd/answer/main.go: The system cannot find the path specified.
原因是路径不对，你可以发现你的文件夹路径末尾是ui,在ui文件夹种没有我需要的answer-data，必须返回到根路径


go mod download
go run cmd/answer/main.go init -C ./answer-data （这个我帮你配好了，不需要走）
go run cmd/answer/main.go run -C ./answer-data

# Apache Answer - Build Q&A platform

A Q&A platform software for teams at any scales. Whether it’s a community forum, help center, or knowledge management platform, you can always count on Answer.

To learn more about the project, visit [answer.apache.org](https://answer.apache.org).

[![LICENSE](https://img.shields.io/github/license/apache/answer)](https://github.com/apache/answer/blob/main/LICENSE)
[![Language](https://img.shields.io/badge/language-go-blue.svg)](https://golang.org/)
[![Language](https://img.shields.io/badge/language-react-blue.svg)](https://reactjs.org/)
[![Go Report Card](https://goreportcard.com/badge/github.com/apache/answer)](https://goreportcard.com/report/github.com/apache/answer)
[![Discord](https://img.shields.io/badge/discord-chat-5865f2?logo=discord&logoColor=f5f5f5)](https://discord.gg/Jm7Y4cbUej)

## Screenshots

![screenshot](docs/img/screenshot.png)

## Quick start

### Running with docker

```bash
docker run -d -p 9080:80 -v answer-data:/data --name answer apache/answer:2.0.0
```

For more information, see [Installation](https://answer.apache.org/docs/installation).

### Plugins

Answer provides a plugin system for developers to create custom plugins and expand Answer’s features. You can find the [plugin documentation here](https://answer.apache.org/community/plugins).

We value your feedback and suggestions to improve our documentation. If you have any comments or questions, please feel free to contact us. We’re excited to see what you can create using our plugin system!

You can also check out the [plugins here](https://answer.apache.org/plugins).

## Building from Source

### Prerequisites

- Golang >= 1.23
- Node.js >= 20
- pnpm >= 9
- [mockgen](https://github.com/uber-go/mock?tab=readme-ov-file#installation) >= 0.6.0
- [wire](https://github.com/google/wire/) >= 0.5.0

### Build

```bash
# Install wire and mockgen for building. You can run `make check` to check if they are installed.
$ make generate
# Install frontend dependencies and build
$ make ui
# Install backend dependencies and build
$ make build
```

## Contributing

Contributions are always welcome!

See [CONTRIBUTING](https://answer.apache.org/community/contributing) for ways to get started.

## License

[Apache License 2.0](https://github.com/apache/answer/blob/main/LICENSE)
