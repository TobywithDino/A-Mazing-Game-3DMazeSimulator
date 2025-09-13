# A Mazing Simulator

此為中央大學資工系必修 **組合語言與系統程式** 期末專案

一款以組合語言撰寫的迷宮模擬器，使用者可以自行編輯 2D 迷宮，並即時體驗在其轉換後的 3D 迷宮中探索的樂趣。

---

## 📸 Demo 預覽

![Demo1](asset/image1.png)
![Demo2](asset/image2.png)
![Demo3](asset/image3.png)

---

## 📖 專案簡介

- 使用者可在程式中繪製 20×20 格子的二維地圖（以 `#` 代表牆、`.` 代表空地、`@` 代表玩家位置）。
- 完成地圖後，系統會使用 **Ray Casting** 技術將地圖轉換為偽 3D 視覺畫面，並且進行實時渲染，讓玩家可以進行第一人稱的迷宮探索。
- 內建 **HUD 抬頭顯示器**、**魚眼模式**、**夜晚模式** 等可切換的顯示功能。

---

## ⚙️ 系統需求與環境設定

- **開發環境**：Visual Studio  
- **函式庫**：Irvine  
- **執行前準備**：
  - 將 **Terminal 視窗設為 200 欄 × 77 列**
  - 字型設為 **Consolas**，大小 **6**
- 執行檔與組語原始碼需放於同一資料夾內。

---

## 🎮 操作說明

### 編輯模式
- 進入程式後按下 **Space** 鍵開始地圖編輯。
- **WASD**：移動游標  
- **E**：繪製/清除牆壁  
- `@` 為玩家起始位置、`#` 為牆壁

### 探索模式
- 編輯完成後再次按下 **Space** 鍵進入迷宮探索。
- **WASD**：移動  
- **Q / E**：向左/右轉動視角  
- **H**：切換 HUD  
- **F**：切換魚眼模式  
- **N**：切換夜晚模式  
- **ESC**：離開程式

---

## 🧠 技術原理

- **地圖座標系統**  
  以一維陣列儲存 20×20 GRID（0=空地、1=牆），用 `COORD` 結構儲存玩家地圖座標，用來進行牆壁碰撞檢測與地圖邏輯判斷:contentReference[oaicite:0]{index=0}。

- **世界座標系統**  
  每格 GRID 對應 32×32 像素，整體為 640×640 世界座標。探索模式中玩家的實際位置會以世界座標浮點值記錄，用來支援平滑移動:contentReference[oaicite:1]{index=1}。

- **第一人稱移動**  
  採用玩家視角方向向量，根據目前角度與 `tangent` 函式計算 `x` 與 `y` 移動分量，按下 **WASD** 時即更新世界座標位置，達成平滑第一人稱移動體驗:contentReference[oaicite:2]{index=2}:contentReference[oaicite:3]{index=3}。

- **碰撞偵測**  
  每次移動時會先將世界座標換算為地圖座標，檢查目標格是否為牆（值為 1），若是則取消此次移動，避免穿牆:contentReference[oaicite:4]{index=4}:contentReference[oaicite:5]{index=5}。

- **Ray Casting（射線投射）**  
  以 Digital Differential Analyzer (DDA) 演算法從玩家位置沿視角方向射出多條射線，計算每條射線與牆壁的碰撞距離，再根據距離反比推算牆高，輸出至 `ScreenBuffer` 並更新至 Console 實現偽 3D 視覺:contentReference[oaicite:6]{index=6}:contentReference[oaicite:7]{index=7}。

- **魚眼模擬**  
  畫面預設開啟魚眼效果，會直接使用實際射線距離作為牆高；若關閉，則會以 `cos` 校正距離，避免畫面邊緣因視角夾角變形:contentReference[oaicite:8]{index=8}。

- **光亮模擬（夜晚模式）**  
  開啟夜晚模式時，射線距離越遠的牆壁字元會越暗；此外，垂直牆與水平牆會使用不同亮度字元繪製，以輔助玩家分辨牆角:contentReference[oaicite:9]{index=9}。


---

## 📁 程式架構

- `main.asm`：程式進入點，呼叫 `game_Loop`
- `game_Loop.asm`：遊戲主體，控制首頁、地圖編輯、探索三種狀態
- `DDA.asm`：實作 Ray Casting / DDA 演算法
- `draw.asm`：繪製畫面與 HUD、處理緩衝區避免閃爍
- `update.asm`：處理玩家輸入、座標更新、遊戲邏輯
- `maps.asm`：地圖資料與地圖/世界座標轉換
- `math.asm`：數學相關函式（距離計算）
- `tangent.asm`：三角函數 `tan()` 查表（0~360°）

---

## 📌 特別說明

- 本專案程式碼約兩千行，詳細註解皆附於程式碼內。
- `tangent.asm` 使用 Python 自動產生 0~360 度 tangent 查表程式碼（約 700 行）。

---

## 🧑‍🤝‍🧑 作者

- 111502558 莊承儒  
- 111502560 許煜祥  