<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 获取后端传来的错误信息（如果有）
    String error = (String) request.getAttribute("error");
    // 如果 error 不为空，说明刚刚登录失败了
    boolean hasError = (error != null && !error.isEmpty());
%>
<!DOCTYPE html>
<html lang="ja"> <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ログイン - はちゅハウス</title>

    <script crossorigin src="https://unpkg.com/react@18/umd/react.development.js"></script>
    <script crossorigin src="https://unpkg.com/react-dom@18/umd/react-dom.development.js"></script>
    <script crossorigin src="https://unpkg.com/dayjs@1/dayjs.min.js"></script>
    <script crossorigin src="https://unpkg.com/antd@5/dist/antd.min.js"></script>
    <script crossorigin src="https://unpkg.com/@ant-design/icons@5/dist/index.umd.js"></script>
    <script crossorigin src="https://unpkg.com/@babel/standalone/babel.min.js"></script>

    <link rel="stylesheet" href="css/style_new.css">
</head>
<body>

    <header class="app-header">
        <a href="#" class="app-logo">
            <img src="images/logo.png" alt="Logo">
            はちゅハウス
        </a>
    </header>

    <div id="root"></div>

    <script type="text/babel">
        const { useState } = React;
        const { Input, Button, Card, ConfigProvider, theme, Space, Alert, Typography } = antd;
        const { UserOutlined, LockOutlined, LoginOutlined } = window.icons; // 获取图标
        const { Title } = Typography;

        // 获取 JSP 传过来的错误状态
        const initialErrorState = <%= hasError %>; 
        const errorMessage = "<%= hasError ? error : "" %>";

        const LoginApp = () => {
            // 定义状态
            const [username, setUsername] = useState('');
            const [password, setPassword] = useState('');
            const [isError, setIsError] = useState(initialErrorState);

            // 点击登录按钮时的处理
            const handleLogin = () => {
                if (!username || !password) {
                    // 如果没填完，自己先报错，不麻烦后端
                    setIsError(true);
                    return;
                }

                // --- Form Bridge 核心逻辑 ---
                // 1. 找到隐藏的 HTML 表单
                const hiddenForm = document.getElementById('hiddenLoginForm');
                const hiddenUser = document.getElementById('hiddenUsername');
                const hiddenPass = document.getElementById('hiddenPassword');

                // 2. 把 React 的值填进去
                hiddenUser.value = username;
                hiddenPass.value = password;

                // 3. 提交表单 (就像普通 JSP 一样提交)
                hiddenForm.submit();
            };

            // 当用户开始重新输入时，去掉红框
            const handleInputChange = (setter) => (e) => {
                setter(e.target.value);
                if (isError) setIsError(false);
            };

            return (
                <div class="login-page-container">
                    <Card 
                        style={{ width: 400, boxShadow: '0 4px 12px rgba(0,0,0,0.1)' }}
                        bordered={false}
                    >
                        <Space direction="vertical" size="large" style={{ width: '100%' }}>
                            
                            <div style={{ textAlign: 'center', marginBottom: 10 }}>
                                <Title level={3} style={{ margin: 0 }}>はちゅハウス</Title>
                                <span style={{ color: '#888' }}>爬虫類・両生類健康管理システム</span>
                            </div>

                            {/* 如果有后端报错，显示一个警告条 */}
                            {isError && errorMessage && (
                                <Alert message={errorMessage} type="error" showIcon />
                            )}

                            <Space direction="vertical" size="middle" style={{ width: '100%' }}>
                                {/* 用户名输入框 */}
                                <Input 
                                    size="large"
                                    placeholder="ユーザー名"
                                    prefix={<UserOutlined style={{ color: 'rgba(0,0,0,.25)' }} />}
                                    value={username}
                                    onChange={handleInputChange(setUsername)}
                                    status={isError ? "error" : ""} // 你的红框需求实现！
                                />

                                {/* 密码输入框 */}
                                <Input.Password
                                    size="large"
                                    placeholder="パスワード"
                                    prefix={<LockOutlined style={{ color: 'rgba(0,0,0,.25)' }} />}
                                    value={password}
                                    onChange={handleInputChange(setPassword)}
                                    status={isError ? "error" : ""} // 红框实现
                                    onPressEnter={handleLogin} // 按回车也能登录
                                />
                            </Space>

                            {/* 登录按钮 */}
                            <Button 
                                type="primary" 
                                block 
                                size="large" 
                                icon={<LoginOutlined />} // 你的登录图标
                                onClick={handleLogin}
                                className="login-form-button"
                            >
                                ログイン
                            </Button>

                            <div style={{ textAlign: 'center', marginTop: 10 }}>
                                アカウントをお持ちでないですか？ <br/>
                                <a href="register.jsp">新規登録はこちら</a>
                            </div>

                        </Space>
                    </Card>
                </div>
            );
        };

        const root = ReactDOM.createRoot(document.getElementById('root'));
        root.render(
            <ConfigProvider
                theme={{
                    token: {
                        colorPrimary: '#52c41a', // 这里我用了绿色(Green)，符合"爬虫/自然"的主题
                        borderRadius: 6,
                    },
                }}
            >
                <LoginApp />
            </ConfigProvider>
        );
    </script>

    <form id="hiddenLoginForm" action="login" method="post" style="display: none;">
        <input type="hidden" id="hiddenUsername" name="username">
        <input type="hidden" id="hiddenPassword" name="password">
    </form>

</body>
</html>