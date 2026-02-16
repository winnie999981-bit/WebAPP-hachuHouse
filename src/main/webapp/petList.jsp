<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.geckolog.model.Pet" %>
<%@ page import="com.geckolog.model.User" %>
<%
    // --- 1. Java 后端逻辑 ---
    User user = (User) session.getAttribute("user");
    List<Pet> petList = (List<Pet>) request.getAttribute("petList");
    
    // 安全检查：如果没有登录，踢回登录页
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String username = user.getUsername();
%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>はちゅハウス - ホーム</title>
    
    <script crossorigin src="https://unpkg.com/react@18/umd/react.development.js"></script>
    <script crossorigin src="https://unpkg.com/react-dom@18/umd/react-dom.development.js"></script>
    <script crossorigin src="https://unpkg.com/dayjs@1/dayjs.min.js"></script>
    <script crossorigin src="https://unpkg.com/antd@5/dist/antd.min.js"></script>
    <script crossorigin src="https://unpkg.com/@ant-design/icons@5/dist/index.umd.js"></script>
    <script crossorigin src="https://unpkg.com/@babel/standalone/babel.min.js"></script>
    
    <link rel="stylesheet" href="css/style_new.css">
</head>
<body>
    <header class="app-header" style="justify-content: space-between;">
        <a href="petList" class="app-logo">
            <img src="images/logo.png" alt="Logo">
            はちゅハウス
        </a>
        <div>
            <a href="logout" style="color: #666; font-size: 14px;">ログアウト</a>
        </div>
    </header>

    <div id="root"></div>

    <script type="text/babel">
        const { Card, Button, Typography, Row, Col, Empty, Tag, Modal, Space, Tooltip, theme, ConfigProvider, message } = antd;
        const { PlusOutlined, EditOutlined, ReadOutlined, DeleteOutlined, UserOutlined } = window.icons;
        const { Title, Paragraph, Text } = Typography;

        // =================================================================
        // 🌟 核心修复区域：数据桥梁 (The Bridge)
        // 这里把 Java 的 List 转换成 JavaScript 的 Array
        // =================================================================
        const petData = [
        <% 
        if (petList != null) {
            for (int i = 0; i < petList.size(); i++) {
                Pet pet = petList.get(i);
                
                // 处理潜在的 null 值，防止 JS 报错
                String pName = (pet.getName() != null) ? pet.getName() : "名無し";
                String pNotes = (pet.getNotes() != null) ? pet.getNotes().replace("\n", " ").replace("\"", "\\\"").replace("'", "\\'") : "";
                String pBirthday = (pet.getBirthday() != null) ? pet.getBirthday().toString() : "";
                // 确保图片路径正确
                String pImage = "images/default.png"; 
                // int 类型的 ID 不需要加引号
                int pId = pet.getId();
        %>
            {
                id: <%= pId %>,   /* 这里直接输出数字，例如 id: 5, */
                name: "<%= pName %>",
                birthday: "<%= pBirthday %>",
                notes: "<%= pNotes %>",
                image: "<%= pImage %>"
            }<%= (i < petList.size() - 1) ? "," : "" %>
        <% 
            }
        } 
        %>
        ];

        // 🛠️ 调试代码：请按 F12 打开控制台查看这里输出了什么
        console.log("=== 调试信息：接收到的宠物数据 ===", petData);

        // =================================================================
        // React 组件区域
        // =================================================================
        const PetListApp = () => {
            const { token } = theme.useToken();

            // 删除确认逻辑
            const handleDeleteClick = (e, petId, petName) => {
                // 阻止链接的默认跳转行为，先弹出确认框
                e.preventDefault(); 
                
                Modal.confirm({
                    title: '削除の確認',
                    content: `本当に「${petName}」を削除しますか？`,
                    okText: '削除',
                    okType: 'danger',
                    cancelText: 'キャンセル',
                    onOk() {
                        // 确认后，手动跳转到删除 Servlet
                        window.location.href = 'deletePet?id=' + petId;
                    },
                });
            };

            return (
                <div style={{ paddingTop: 80, paddingBottom: 50, maxWidth: 1200, margin: '0 auto', paddingLeft: 20, paddingRight: 20 }}>
                    
                    <div style={{ marginBottom: 30, display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                        <Title level={2} style={{ margin: 0 }}>
                            うちの子リスト
                            <Tag color="blue" style={{ marginLeft: 10 }}>{petData.length}匹</Tag>
                        </Title>
                        <Button type="primary" size="large" icon={<PlusOutlined />} href="addPet.jsp">
                            新規追加
                        </Button>
                    </div>

                    {petData.length > 0 ? (
                        <Row gutter={[24, 24]}>
                            {petData.map(pet => (
                                <Col xs={24} sm={12} md={8} lg={6} key={pet.id}>
                                    <Card
                                        hoverable
                                        cover={
                                            <div style={{ height: 180, overflow: 'hidden', background: '#f5f5f5', display: 'flex', justifyContent: 'center', alignItems: 'center' }}>
                                                <img alt={pet.name} src={pet.image} style={{ width: '100%', height: '100%', objectFit: 'cover' }} />
                                            </div>
                                        }
                                        /* 🌟 这里是跳转链接的生成逻辑 */
                                        actions={[
                                            <Tooltip title="健康日誌">
                                                {/* 注意：这里使用了字符串拼接 'logList?petId=' + pet.id */}
                                                <a href={'logList?petId=' + pet.id} style={{ display: 'block', color: token.colorPrimary }}>
                                                    <ReadOutlined style={{ fontSize: 20 }} />
                                                </a>
                                            </Tooltip>,
                                            <Tooltip title="編集">
                                                <a href={'editPet?id=' + pet.id} style={{ display: 'block', color: '#faad14' }}>
                                                    <EditOutlined style={{ fontSize: 20 }} />
                                                </a>
                                            </Tooltip>,
                                            <Tooltip title="削除">
                                                <a href="#" onClick={(e) => handleDeleteClick(e, pet.id, pet.name)} style={{ display: 'block', color: '#ff4d4f' }}>
                                                    <DeleteOutlined style={{ fontSize: 20 }} />
                                                </a>
                                            </Tooltip>,
                                        ]}
                                    >
                                        <Card.Meta
                                            title={
                                                <div style={{ display: 'flex', justifyContent: 'space-between' }}>
                                                    <span>{pet.name}</span>
                                                    {/* 🛠️ 调试显示：如果这里看不到 ID，说明数据源有问题 */}
                                                    <Text type="secondary" style={{ fontSize: 10 }}>ID: {pet.id}</Text>
                                                </div>
                                            }
                                            description={
                                                <div>
                                                    <div>🎂 {pet.birthday || "---"}</div>
                                                    <Paragraph ellipsis={{ rows: 2 }} type="secondary" style={{ fontSize: 12, marginTop: 5 }}>
                                                        {pet.notes || "メモなし"}
                                                    </Paragraph>
                                                </div>
                                            }
                                        />
                                    </Card>
                                </Col>
                            ))}
                        </Row>
                    ) : (
                        <Empty description="まだペットがいません" style={{ marginTop: 50 }}>
                            <Button type="primary" href="addPet.jsp">追加する</Button>
                        </Empty>
                    )}
                </div>
            );
        };

        const root = ReactDOM.createRoot(document.getElementById('root'));
        root.render(
            <ConfigProvider theme={{ token: { colorPrimary: '#52c41a', borderRadius: 8 } }}>
                <PetListApp />
            </ConfigProvider>
        );
    </script>
</body>
</html>