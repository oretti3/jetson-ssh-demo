# プロジェクト計画: Instant-Dev-Environment (YOLOv8 Real-time Inference Lab)

## 1. 概要
Jetson Orin Nano上でYOLOv8をGPU加速させて動作させる即時実行可能な開発環境を提供する。
ユーザーは `docker-compose up` だけでJupyterLab環境を立ち上げ、物体検出のデモを実行できる。

## 2. ゴール (提供価値)
- **環境汚染なし**: ホストOSを汚さないDocker完結型。
- **GPU動作保証**: PyTorch + CUDA構成済みのベースイメージ使用。
- **即時デモ**: サンプル画像/動画による推論をすぐに試せるNotebook同梱。

## 3. 技術スタック
- **Base Image**: `dusty-nv/l4t-pytorch:r36.2.0` (JetPack 6対応)
- **Middleware**: JupyterLab
- **AI Framework**: Ultralytics YOLOv8
- **Visualization**: OpenCV (Headless), Matplotlib

## 4. 実装ステップ
### Step 1: Docker環境構築
- `Dockerfile`
  - Base: `dusty-nv/l4t-pytorch:r36.2.0`
  - Install: `ultralytics`, `jupyterlab`, `matplotlib`
  - Workdir: `/workspace`
  - Cmd: JupyterLab (No password)
- `docker-compose.yml`
  - Runtime: `nvidia`
  - Volume: `.:/workspace`
  - Port: `8888:8888`

### Step 2: デモ実装
- `demo.ipynb`
  - GPU確認 (`torch.cuda.is_available()`)
  - YOLOv8nモデルロード
  - 画像推論とインライン表示

### Step 3: ドキュメント
- `README.md`
  - 前提条件 (JetPack, Docker)
  - 使い方 (Git clone -> Up)
  - デモGIF

## 5. 評価指標
- GPUで推論が動作していること。
- クリーン環境からの再現性があること。
- ブラウザのみで完結すること。
