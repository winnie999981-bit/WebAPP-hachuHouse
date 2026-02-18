<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.geckolog.model.Pet" %>
<%@ page import="com.geckolog.model.User" %>
<%
    // --- Java バックエンドロジック ---
    User user = (User) session.getAttribute("user");
    List<Pet> petList = (List<Pet>) request.getAttribute("petList");
    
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
    
    <style>
        .pet-name-cell {
            display: flex;
            align-items: center;
            gap: 12px; 
        }
        /* 検索ボックスのスタイル微調整 */
        .search-bar {
            width: 250px;
            transition: all 0.3s;
        }
        .search-bar:focus-within {
            width: 300px; /* フォーカス時に少し幅を広げ、インタラクティブ感を出す */
        }
    </style>
</head>
<body>
    <div id="root"></div>

    <script type="text/babel">
        const { useState } = React; // 検索ステート管理用のuseStateをインポート
        const { Table, Button, Typography, Space, Tooltip, theme, ConfigProvider, Modal, Avatar, Layout, Input } = antd;
        const { 
            PlusOutlined, EditOutlined, ReadOutlined, DeleteOutlined, 
            UserOutlined, SettingOutlined, LogoutOutlined, SearchOutlined 
        } = window.icons;
        
        const { Title, Text } = Typography;
        const { Header, Content } = Layout;

        // =================================================================
        // 🌟 コアデータブリッジ (The Bridge) 
        // =================================================================
        const currentUser = "<%= username %>";
        
        const petData = [
        <% 
        if (petList != null) {
            for (int i = 0; i < petList.size(); i++) {
                Pet pet = petList.get(i);
                String pName = (pet.getName() != null) ? pet.getName() : "名無し";
                String pNotes = (pet.getNotes() != null) ? pet.getNotes().replace("\n", " ").replace("\"", "\\\"").replace("'", "\\'") : "";
                String pBirthday = (pet.getBirthday() != null) ? pet.getBirthday().toString() : "";
                String pImage = "images/default.png"; 
                int pId = pet.getId();
        %>
            {
                key: <%= pId %>,
                id: <%= pId %>,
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

        // =================================================================
        // React コンポーネント
        // =================================================================
        const PetListApp = () => {
            const { token } = theme.useToken();
            const [searchText, setSearchText] = useState(''); // 🔎 検索ステート

            // 1. 削除ロジック（名前表示の修正）
            const handleDelete = (petId, petName) => {
                Modal.confirm({
                    title: '削除の確認',
                    // ここのcontentは渡されたpetNameを正しく読み取れる
                    content: (
                        <div>
                           本当に「<span style={{fontWeight: 'bold', color: '#ff4d4f'}}>{petName}</span>」を削除しますか？<br/>
                           <span style={{fontSize: '12px', color: '#999'}}>この操作は取り消せません。</span>
                        </div>
                    ),
                    okText: '削除',
                    okType: 'danger',
                    cancelText: 'キャンセル',
                    onOk() {
                        window.location.href = 'deletePet?id=' + petId;
                    },
                });
            };

            // 2. 検索ロジック（フィルタリング処理）
            // 入力された文字に基づいてpetData配列をフィルタリング
            const filteredData = petData.filter(pet => {
                if (!searchText) return true; // 検索入力がない場合はすべて表示
                // 名前を小文字に変換して比較し、あいまい検索を実現
                return pet.name.toLowerCase().includes(searchText.toLowerCase());
            });

            // 3. テーブル列定義
            const columns = [
                {
                    title: '', 
                    dataIndex: 'image',
                    key: 'avatar',
                    width: 60,
                    render: (text, record) => (
                        <Avatar 
                            size="large" 
                            src={record.image} 
                            icon={<UserOutlined />} 
                            style={{ backgroundColor: '#fde3cf', color: '#f56a00' }}
                        />
                    ),
                },
                {
                    title: '名前',
                    dataIndex: 'name',
                    key: 'name',
                    render: (text) => <span style={{ fontWeight: 'bold', fontSize: '15px' }}>{text}</span>,
                },
                {
                    title: '誕生日 / お迎え日',
                    dataIndex: 'birthday',
                    key: 'birthday',
                    render: (text) => text || <Text type="secondary">-</Text>,
                },
                {
                    title: 'メモ',
                    dataIndex: 'notes',
                    key: 'notes',
                    responsive: ['md'],
                    render: (text) => <Text type="secondary" ellipsis={{ tooltip: true }} style={{ maxWidth: 200 }}>{text}</Text>,
                },
                {
                    title: '操作',
                    key: 'action',
                    width: 150,
                    render: (_, record) => (
                        <Space size="middle">
                            <Tooltip title="健康日誌">
                                <a href={'logList?petId=' + record.id} style={{ color: token.colorPrimary }}>
                                    <ReadOutlined style={{ fontSize: '18px' }} />
                                </a>
                            </Tooltip>
                            <Tooltip title="編集">
                                <a href={'editPet?id=' + record.id} style={{ color: '#faad14' }}>
                                    <EditOutlined style={{ fontSize: '18px' }} />
                                </a>
                            </Tooltip>
                            <Tooltip title="削除">
                                {/* 名前を確実に取得するため、recordオブジェクト全体を削除関数に渡す */}
                                <a onClick={() => handleDelete(record.id, record.name)} style={{ color: '#ff4d4f' }}>
                                    <DeleteOutlined style={{ fontSize: '18px' }} />
                                </a>
                            </Tooltip>
                        </Space>
                    ),
                },
            ];

            return (
                <Layout style={{ minHeight: '100vh', background: 'transparent' }}>
                    {/* Header */}
                    <Header style={{ 
                        display: 'flex', 
                        alignItems: 'center', 
                        justifyContent: 'space-between',
                        background: 'rgba(255, 255, 255, 0.85)', 
                        backdropFilter: 'blur(8px)',
                        padding: '0 24px',
                        position: 'fixed', width: '100%', zIndex: 10,
                        borderBottom: '1px solid rgba(0,0,0,0.05)',
                        boxShadow: '0 2px 8px rgba(0,0,0,0.02)'
                    }}>
                        <a href="petList" style={{ display: 'flex', alignItems: 'center', color: '#333', fontSize: '18px', fontWeight: 'bold', textDecoration: 'none' }}>
                            <img src="images/logo.png" alt="Logo" style={{ height: 32, marginRight: 10 }} />
                            はちゅハウス
                        </a>
                        <Space size="large">
                            <span style={{ fontWeight: 500 }}>
                                <UserOutlined style={{ marginRight: 5 }} />
                                {currentUser}
                            </span>
                            <Tooltip title="アカウント設定">
                                <Button shape="circle" icon={<SettingOutlined />} href="settings.jsp" />
                            </Tooltip>
                            <Tooltip title="ログアウト">
                                <Button shape="circle" danger icon={<LogoutOutlined />} href="logout" />
                            </Tooltip>
                        </Space>
                    </Header>

                    {/* Content */}
                    <Content style={{ padding: '100px 20px 50px', maxWidth: '1000px', width: '100%', margin: '0 auto' }}>
                        
                        {/* 🌟 トップツールバー：タイトル + 検索 + 新規作成ボタン */}
                        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 24, flexWrap: 'wrap', gap: 15 }}>
                            <Title level={2} style={{ margin: 0 }}>うちの子一覧</Title>
                            
                            <Space size="middle">
                                {/* 🔎 検索ボックス (Filledスタイル) */}
                                <Input.Search 
                                    placeholder="名前で検索..." 
                                    variant="filled"
                                    allowClear 
                                    onChange={(e) => setSearchText(e.target.value)} // リアルタイム検索
                                    className="search-bar"
                                />
                                
                                <Button 
                                    type="primary" 
                                    size="large" 
                                    icon={<PlusOutlined />} 
                                    href="addPet.jsp"
                                    style={{ borderRadius: 6, paddingLeft: 20, paddingRight: 20 }}
                                >
                                    新しい家族
                                </Button>
                            </Space>
                        </div>

                        {/* Table */}
                        <Table 
                            columns={columns} 
                            dataSource={filteredData}  /* 🌟 フィルタリング後のデータを使用 */
                            pagination={{ pageSize: 10 }} /* 🌟 自動ページネーション：1ページ10件 */
                            style={{ 
                                background: '#fff', 
                                borderRadius: 8, 
                                overflow: 'hidden',
                                boxShadow: '0 4px 12px rgba(0,0,0,0.05)'
                            }}
                            locale={{ emptyText: 'データがありません' }}
                        />
                    </Content>
                </Layout>
            );
        };

        const root = ReactDOM.createRoot(document.getElementById('root'));
        root.render(
            <ConfigProvider theme={{ token: { colorPrimary: '#52c41a', borderRadius: 6 } }}>
                <PetListApp />
            </ConfigProvider>
        );
    </script>
</body>
</html>