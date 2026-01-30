# Instant-Dev-Environment: YOLOv8 on Jetson Orin Nano

🚀 **Docker一発で立ち上がる、YOLOv8リアルタイム推論ラボ**

このリポジトリは、NVIDIA Jetson上でYOLOv8を用いた物体検出を即座に試せる開発環境を提供します。
`dusty-nv/l4t-pytorch` をベースに、JupyterLab環境を構築します。

## ✨ 特徴
- **環境汚染なし**: ホストOS (JetPack) を汚さず、コンテナ内で完結。
- **GPU動作保証**: PyTorchがCUDA (GPU) を認識済み。
- **即時デモ**: `docker-compose up` 後、すぐに推論を試せる `demo.ipynb` を同梱。
- **カメラ連携**: USB/CSIカメラを使用したリアルタイム推論デモ `live_demo.ipynb` をサポート。

## 🛠 前提条件 (Prerequisites)
以下の環境が整っていることを確認してください。
- **Hardware**: NVIDIA Jetson Orin Nano (Recommended)
- **OS**: JetPack 6 (L4T r36.2.0)
- **Software**:
  - `docker`
  - `docker-compose`
  - `nvidia-container-runtime` (JetPackに標準搭載)

## 🚀 使い方 (Usage)

### 1. 起動
リポジトリをクローンし、Dockerコンテナを起動します。
初回起動時はベースイメージのダウンロードとビルドに時間がかかります（数十分かかる場合があります）。

```bash
git clone <repository-url>
cd <repository-directory>
docker compose up
```

### 2. デモ実行
コンテナが起動すると、コンソールにJupyterLabのURLが表示されますが、以下のURLでアクセスできます。

- URL: [http://localhost:8888](http://localhost:8888)

JupyterLabが開いたら、ファイルブラウザから `demo.ipynb` をダブルクリックして開いてください。
上から順にセルを実行すると、YOLOv8nモデルのロードと推論（バスの画像検出）が行われます。

### 3. リアルタイムデモ (カメラ必須)
カメラを接続している場合、`live_demo.ipynb` を開いて実行すると、カメラ映像に対するリアルタイム物体検出を試すことができます。
**注意**: 事前にカメラデバイス (`/dev/video0`) が接続されている必要があります。

### 4. 終了
終了するには、ターミナルで `Ctrl + C` を押して停止してください。
コンテナを完全に削除する場合は以下を実行します：

```bash
docker compose down
```

## 📂 ファイル構成
- `Dockerfile`: 環境構築定義
- `docker-compose.yml`: オーケストレーション設定
- `demo.ipynb`: 動作確認用Notebook (静止画)
- `live_demo.ipynb`: リアルタイム推論用Notebook (カメラ)
- `docs/`: 開発計画ドキュメント

## 🧩 トラブルシューティング
- **GPUが見つからない**: `docker-compose.yml` の `runtime: nvidia` が指定されているか、ホスト側で `nvidia-smi` (または `jtop`) が動作するか確認してください。
- **ディスク容量不足**: Dockerイメージが大きいため、十分な空き容量 (20GB以上推奨) を確保してください。
