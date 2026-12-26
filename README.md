# 日文 30 分｜Supabase 雲端版（已填入專案連線資訊）

這份網站已設定你提供的 Supabase Project URL 與公開 publishable key。保留原本練習內容，新增 Email/Password 註冊登入與雲端進度同步。每位登入者的進度存在 `public.user_progress`，並透過 RLS 限制只能讀寫自己的資料。

## 已完成
- Supabase Project URL 與公開 publishable key 已寫入 `index.html`。
- 資料表 SQL：`supabase-schema.sql`（你已成功執行，可不必重跑）。
- 網站不需要建置指令，是純靜態 HTML。

## 1. 上傳到 GitHub
1. 解壓縮部署 ZIP。
2. 到 https://github.com/new 建立一個 Repository，例如 `japanese-learning-app`。可設為 Private。
3. 將資料夾內的 `index.html`、`supabase-schema.sql`、`README.md` 上傳到 Repository 根目錄（不要把整個外層資料夾再包一層）。

## 2. 用 Vercel 發布
1. 到 https://vercel.com 登入，選擇 Add New → Project。
2. 連結 GitHub，選擇 `japanese-learning-app` Repository，按 Import。
3. Framework Preset 選 `Other`。
4. Build Command 留空；Output Directory 填 `.`（或留空使用預設靜態輸出）。
5. 按 Deploy，等待部署完成並複製 Vercel 網址（例如 `https://japanese-learning-app-xxxx.vercel.app`）。

## 3. 設定 Supabase 登入回呼網址
1. 回 Supabase → Authentication → URL Configuration。
2. Site URL 填入 Vercel 正式網址，例如 `https://你的專案.vercel.app`。
3. Redirect URLs 也新增同一網址及 `https://你的專案.vercel.app/**`。
4. 儲存設定。

## 4. 測試
1. 開啟 Vercel 網址，輸入 Email 和至少 6 碼密碼，按「建立帳號」。
2. 若啟用 Email confirmation，先到信箱點驗證連結，再回網站登入。
3. 做幾題練習，確認狀態顯示「已同步」。
4. 用另一台裝置或無痕視窗登入同一帳號，確認進度載入。

## 安全注意
- HTML 內只有公開的 Supabase publishable key；這是前端可使用的公開金鑰，資料安全依靠 RLS 政策。
- 絕對不要把 `service_role` 或 secret key 放進網站、GitHub 或傳給他人。
- 如果你曾把資料庫密碼或 secret key 貼到公開地方，請立即輪替。

## 使用方式
- 登入同一帳號可跨手機、平板、電腦同步進度。
- 練習進度會自動同步，瀏覽器 localStorage 同時保留本機備份。
- 未登入時仍可練習，但只保存在當前瀏覽器。
- 首次登入時若雲端尚無資料，會把該瀏覽器原有進度上傳；若雲端已有資料，則以雲端資料為準。


## 計時器行為

網站載入時會顯示第一題，但不會自動開始計時。使用者第一次按下「下一題／下一句」時，計時器會立即開始；之後仍可使用計時器按鈕暫停或繼續。若計時已達 30 分鐘，則不會重新啟動。


## 主題與句庫更新（2026-12）

- 主題選單旁新增「主題」標籤。
- 新增「綜合主題（全部情境混合）」；會從所有主題句與原有 JLPT 例句中出題。
- 新增 12 個生活／工作／網路等主題、96 句原創日文練習句，保留原有句子、詞彙與進度資料格式。
- 新句庫涵蓋居家、社交、健康、銀行租屋、職場進度、商務郵件電話、客服、社群媒體、網路購物科技、學習考試、旅行住宿、天氣公共生活等場景。
- 句子為本專案新增的原創教學例句；句庫設計參考公開日語學習資源的情境範圍。Tatoeba 文字資料另有 CC BY 2.0 FR 與 CC0 分類，若日後匯入其原文句子，須依各句授權及作者資訊標示來源；本版不把未逐句核對授權的資料直接複製進來。

參考資源：
- Tatoeba 下載與授權說明：https://tatoeba.org/en/downloads
- Tatoeba 專案使用條款說明：https://en.wiki.tatoeba.org/articles/show/using-the-tatoeba-corpus


## 題庫擴充（Tatoeba）

新增的例句取自 Tatoeba（CC BY 2.0 FR），經 Helsinki-NLP Tatoeba-Challenge（CC BY-NC-SA 4.0，限非商業使用）整理；中文以 OpenCC 轉繁體，假名與分詞由 fugashi/UniDic 自動產生。

## 題目難度與翻譯品質更新（2026-12）

- 句意理解改為五選一；干擾選項優先從同一牌組挑選，並參考日文詞彙重疊、句子長度、疑問句型與中文譯文長度，避免出現一看就能排除的無關選項。
- 助詞題改用容易混淆的助詞組合；動詞／形容詞題會以相同活用位置產生選項；單字題優先使用相同詞性與相近 JLPT 級別的詞彙作為干擾選項。
- 修正第一筆單字索引的讀取問題，避免首個單字無法取得詞性資料。
- 新增 67 筆繁體中文翻譯修訂，優先修正明顯錯譯、直譯腔與不自然的用詞。
- 題庫中尚有其他自動翻譯句子未逐句人工校訂；遇到不自然的譯文仍可能需要後續修訂。

## 私人日語牌組擴充（2026-12）

- 新增「追加例句｜私人日語牌組（2,066句）」主題，匯入上傳牌組中的 2,066 筆日語例句。
- 清理繁體中文題目，針對明顯錯譯、羅馬字音譯、中文句意不自然，以及混入原始文法說明的內容進行語境修訂；原本自然且正確的翻譯予以保留。
- 保留原句刻意未完結的片語形式，避免把教學例句改寫成與原始日文結構不同的完整句子。
- 新主題沿用既有五選一題型與相似度干擾選項邏輯，優先從同一新增牌組挑選相近句型與詞彙的選項，使難度與原有題庫一致。
- 原始牌組中的英文補充筆記與課程說明並未當作中文測驗題目匯入，避免將英文文法講義直接混入中日翻譯練習。
