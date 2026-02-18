<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // バックエンドからのエラーメッセージを取得（存在する場合）
    String error = (String) request.getAttribute("error");
    // errorが空でない場合、直前のログイン試行が失敗したと判定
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
        const { UserOutlined, LockOutlined, LoginOutlined } = window.icons; // アイコンの取得
        const { Title } = Typography;

        // JSPから渡されたエラーステータスを取得
        const initialErrorState = <%= hasError %>; 
        const errorMessage = "<%= hasError ? error : "" %>";

        const LoginApp = () => {
            // ステート（状態）の定義
            const [username, setUsername] = useState('');
            const [password, setPassword] = useState('');
            const [isError, setIsError] = useState(initialErrorState);

            // ログインボタン押下時の処理
            const handleLogin = () => {
                if (!username || !password) {
                    // 入力が不完全な場合、フロントエンド側でエラーを表示（サーバーへのリクエストを送信しない）
                    setIsError(true);
                    return;
                }

                // --- フォームブリッジ（Form Bridge）のコアロジック ---
                // 1. 隠しHTMLフォーム要素を取得
                const hiddenForm = document.getElementById('hiddenLoginForm');
                const hiddenUser = document.getElementById('hiddenUsername');
                const hiddenPass = document.getElementById('hiddenPassword');

                // 2. Reactのステート値を隠しフォームにセット
                hiddenUser.value = username;
                hiddenPass.value = password;

                // 3. フォームを送信（通常のJSPと同様の送信処理）
                hiddenForm.submit();
            };

            // ユーザーが再入力を開始した際、エラー表示（赤い枠）を解除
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

                            {/* バックエンドエラーがある場合、アラートを表示 */}
                            {isError && errorMessage && (
                                <Alert message={errorMessage} type="error" showIcon />
                            )}

                            <Space direction="vertical" size="middle" style={{ width: '100%' }}>
                                {/* ユーザー名入力フィールド */}
                                <Input 
                                    size="large"
                                    placeholder="ユーザー名"
                                    prefix={<UserOutlined style={{ color: 'rgba(0,0,0,.25)' }} />}
                                    value={username}
                                    onChange={handleInputChange(setUsername)}
                                    status={isError ? "error" : ""} // エラーステータスに応じて入力枠を赤く表示
                                />

                                {/* パスワード入力フィールド */}
                                <Input.Password
                                    size="large"
                                    placeholder="パスワード"
                                    prefix={<LockOutlined style={{ color: 'rgba(0,0,0,.25)' }} />}
                                    value={password}
                                    onChange={handleInputChange(setPassword)}
                                    status={isError ? "error" : ""} // エラーステータスに応じて入力枠を赤く表示
                                    onPressEnter={handleLogin} // Enterキー押下時にもログイン処理を実行
                                />
                            </Space>

                            {/* ログインボタン */}
                            <Button 
                                type="primary" 
                                block 
                                size="large" 
                                icon={<LoginOutlined />} // ログインアイコン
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
                        colorPrimary: '#52c41a', // テーマカラー：爬虫類・自然をイメージした緑色（Green）を設定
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