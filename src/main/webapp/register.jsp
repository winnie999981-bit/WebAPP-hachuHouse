<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String error = (String) request.getAttribute("error");
    // nullや特殊文字によるJS構造の破壊を防止するためエスケープ処理
    String jsErrorMsg = (error != null) ? error.replace("'", "\\'").replace("\n", " ") : "";
%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>新規登録 - はちゅハウス</title>
    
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
        <a href="login.jsp" class="app-logo">
            <img src="images/logo.png" alt="Logo">
            はちゅハウス
        </a>
    </header>

    <div id="root"></div>

    <script type="text/babel">
        const { useState, useEffect } = React;
        const { Input, Button, Card, ConfigProvider, theme, Space, Typography, message } = antd;
        const { UserOutlined, LockOutlined, UserAddOutlined } = window.icons; 
        const { Title } = Typography;

        const serverError = '<%= jsErrorMsg %>';

        const RegisterApp = () => {
            const [username, setUsername] = useState('');
            const [password, setPassword] = useState('');
            
            const [messageApi, contextHolder] = message.useMessage();

            useEffect(() => {
                if (serverError) {
                    messageApi.open({
                        type: 'error',
                        content: serverError,
                    });
                }
            }, []);

            const handleRegister = () => {
                if (!username || !password) {
                    messageApi.open({
                        type: 'warning',
                        content: 'すべての項目を入力してください。', 
                    });
                    return;
                }

                const hiddenForm = document.getElementById('hiddenRegisterForm');
                document.getElementById('hiddenUsername').value = username;
                document.getElementById('hiddenPassword').value = password;
                hiddenForm.submit();
            };

            return (
                <div className="login-page-container">
                    {contextHolder}
                    
                    <Card 
                        /* 視覚的な差別化 1: 上部に青いボーダーを追加し、ログイン画面と一目で区別できるようにする */
                        style={{ 
                            width: 400, 
                            boxShadow: '0 8px 24px rgba(0,0,0,0.12)', /* 影を少し濃くして、より際立たせる */
                            borderTop: '4px solid #1677ff' 
                        }}
                        bordered={false}
                    >
                        <Space direction="vertical" size="large" style={{ width: '100%' }}>
                            <div style={{ textAlign: 'center', marginBottom: 10 }}>
                                {/* 文言を修正済み */}
                                <Title level={3} style={{ margin: 0 }}>新規登録</Title>
                                <span style={{ color: '#888' }}>ペットの健康管理を始めましょう</span>
                            </div>

                            <Space direction="vertical" size="middle" style={{ width: '100%' }}>
                                <Input 
                                    size="large"
                                    placeholder="ユーザー名"
                                    prefix={<UserOutlined style={{ color: 'rgba(0,0,0,.25)' }} />}
                                    value={username}
                                    onChange={(e) => setUsername(e.target.value)}
                                />
                                <Input.Password
                                    size="large"
                                    placeholder="パスワード"
                                    prefix={<LockOutlined style={{ color: 'rgba(0,0,0,.25)' }} />}
                                    value={password}
                                    onChange={(e) => setPassword(e.target.value)}
                                    onPressEnter={handleRegister}
                                />
                            </Space>

                            <Button 
                                type="primary" 
                                block 
                                size="large" 
                                icon={<UserAddOutlined />}
                                onClick={handleRegister}
                                className="login-form-button"
                            >
                                {/* ボタンの文言も統一 */}
                                新規登録
                            </Button>

                            <div style={{ textAlign: 'center', marginTop: 10 }}>
                                すでにアカウントをお持ちですか？ <br/>
                                <a href="login.jsp" style={{ color: '#1677ff', fontWeight: 'bold' }}>ログインはこちら</a>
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
                        /* 視覚的な差別化 2: 
                           Ant Designの特徴的な青色（#1677ff）を使用。
                           ログインページの緑色と明確な対比を持たせ、
                           ユーザーが「入力/新規作成」状態であることを直感的に認識できるようにする。
                        */
                        colorPrimary: '#1677ff', 
                        borderRadius: 6 
                    },
                }}
            >
                <RegisterApp />
            </ConfigProvider>
        );
    </script>

    <form id="hiddenRegisterForm" action="register" method="post" style="display: none;">
        <input type="hidden" id="hiddenUsername" name="username">
        <input type="hidden" id="hiddenPassword" name="password">
    </form>
</body>
</html>