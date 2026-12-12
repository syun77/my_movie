# アプリアイコン表示の更新（完了）

- 2026-12-12 22:34 JST。アプリ内のICNSと署名は有効。バンドル直下の更新日時が旧日付のままだったためtouchし、ユーザーセッションでLaunch Servicesにdist/MV Studio.appを再登録した。
- 登録先とCFBundleIconFileを確認。NSWorkspaceで解決したアイコンを /tmp/mv-studio-registered-icon.png に書き出し、尖った波形と明るい再生マークを目視確認。Finder・Dock画面での目視は未実施。
- AGENTS.mdとPROGRESS.mdのみ変更。アプリコード変更なし、再ビルド不要。実行中の処理なし。

# アプリアイコンの組み込み（完了）

- 2026-12-12 22:32 JST。尖った波形と明るい再生マークのアイコンをMV Studio.appに組み込んだ。
- scripts/build-app.shでPNGからICNSを生成し、署名前にリソースとInfo.plistを設定。AGENTS.mdに原本と組み込み方法を記録。
- 制限環境でdsymutilが失敗したため、許可環境で再実行し成功。ログは /tmp/mv-studio-icon-build.log。dist/MV Studio.appのplist、ICNS展開と1024×1024・アルファ、署名を確認。bash構文とgit diff --checkも成功。
- 実行中の処理なし。Dock・Finder上での目視は未実施。

# アプリアイコンの形状調整（完了）

- 2026-12-12 22:30 JST。波形を直線的に尖らせ、大きな淡いミント色の再生マークを中央に配置。
- assets/mv-studio-icon-sharp.pngを保存。目視とsipsで図柄、1024×1024 px、アルファチャンネルを確認。
- 画像の作成完了。アプリへの組み込みは未実施。実行中の処理なし。

# アプリアイコンのフラット化（完了）

- 2026-12-12 22:28 JST。音声波形と再生マークを残し、紺とターコイズのフラットな配色に変更。
- assets/mv-studio-icon-flat.pngを保存。目視とsipsで図柄・1024×1024 px・アルファチャンネルを確認。PROGRESS.mdを更新。
- 画像の作成完了。アプリへの組み込みは未実施。実行中の処理なし。

# アプリアイコン画像の作成（完了）

- 2026-12-12 22:26 JST。MV Studio用に音声波形と再生マークを組み合わせたアイコン画像を作成。
- assets/mv-studio-icon.pngの図柄を確認し、1024×1024 px・アルファチャンネル付きPNGであることを検証。PROGRESS.mdを更新。
- 画像の作成まで完了。アプリへの組み込みと再ビルドは今回の対象外。実行中の処理なし。

# Spine物理と表示切替の実装（完了）

- 2026-12-12 22:17 JST。Tests/testdata.json原本を読み込み、回転物理・口の切替・ブレンド・シーク・MP4に対応。素材は未変更。
- 変更はSpineBridge.cpp/.h、SpineAsset、SpineValidation、SpinePoseProvider、App、VisualTrack/Editor/AssetLoader/AssetManager、SpineTests、SpinePhysicsTests、VideoTimelineTests、README、docs/ARCHITECTUREとSPINE各書、AGENTS、PROGRESS。検証共通化、PNG変換の整理、世代取消を実施。
- MV_SPINE_PHYSICS_DIR="$PWD/Tests" swift test --disable-sandbox --filter 'Spine|AppLifecycleTests|InspectorFilterTests|VideoTimelineTests|VisualAssetLoader' は37件成功、別の外部モデル1件スキップ（/tmp/spine-verified.log）。原本22アニメ、37キー、物理4領域、3段MP4、保存復元・シークを検証。測定はdocs/SPINE_PHYSICS_ATTACHMENTS.md参照。
- ./scripts/build-app.sh 成功（/tmp/spine-app-build.log）。dist/MV Studio.appの署名検証とgit diff --check成功。実行中処理なし。
- 全件は画像演出など8件失敗後ImageAnimationTestsのVisualEditor初期化中に停止（/tmp/spine-all.log）。変更前f9ae891の一時コピーで同じ8件・停止を再現（/tmp/spine-baseline.log）。既存の障害は未修正。実機GUIでの手動再生とSpine側の参照映像比較は未実施。
- 次は最新アプリでtestdata.jsonとtestdata-fixed-creases.atlasを選び、hair_physics_demoとexpressions_showcaseを確認できる。

# Spine物理・表示切替の設計（完了）

- 2026-12-12 22:06 JST。testdata.jsonの原本対応を設計。docs/SPINE_PHYSICS_ATTACHMENTS.mdを作成し、docs/ARCHITECTURE.mdからリンク。AGENTS.mdにランタイムの制約を記録。PROGRESS.md更新。
- 原本の22アニメ、25ボーン、4物理制約、7アニメ37キーと表情の全切替時刻を照合。相対リンク・空白・git diff --check確認済み。文書のみでビルド不要。実行中処理なし。
- 未実装。次は表示切替とブレンドのfixture、物理の固定ステップ・逆シーク、原本での受入試験。長尺性能と時刻上限は要評価。

# Tests/testdata.json 読込検証（完了）

- 2026-12-12 22:03 JST。現行VisualAssetLoader.inspectにtestdata-fixed-creases.atlasを指定。原本は物理制約4件で拒否。制約のみ除いた一時コピーも7アニメのslots.attachmentで拒否。両方除いたコピーはサムネイル生成・22件の開始/中間のレイヤー取得成功。
- 一時コピーでswift test --disable-sandbox --filter ReadTests。ログ /private/tmp/mv-read.kcyiQ7/{original,read}.log。変更はAGENTS.md、PROGRESS.mdのみ。原本・コード変更なし。実行中処理なし。原本の再現には物理制約・表示切替への対応が必要。今回の検証は終了。

# 項目選択時のスクロール（完了）

- 最終更新: 2026-11-23 JST。要件: 「項目を選んで編集…」で基本パラメータを選んだときも編集欄へスクロールする。
- 実装/整理: メニューの選択アクションに基本項目のレイアウト確定と編集欄へのスクロールを追加。共通選択処理には追加せず、ノブ操作やタイムライン選択への影響を避ける。既存の未コミット変更は保持。
- 変更: VisualEditor.swift、InspectorFilterTests.swift、docs/CLIP_INSPECTOR.md、AGENTS.md、PROGRESS.md。
- 検証: InspectorFilterTests全11件成功（/tmp/my-movie-picker-scroll-tests.log）。画面下部からの基本項目選択とモデル不変を確認。git diff --check成功。
- ビルド: 制限環境のdsymutil失敗後、許可環境で./scripts/build-app.sh成功。最新dist/MV Studio.app生成・署名済み（/tmp/my-movie-picker-scroll-build.log）。
- 次: 最新アプリを再起動して利用する。手動GUI未確認。実行中処理・今回の未解決障害なし。

# 項目選択ドロップダウンの説明（完了）

- 最終更新: 2026-11-23 JST。要件: クリップタブの「項目を選んで編集…」の役割を確認。
- 確認結果: 変更のみ表示で隠れた項目を一時表示する編集入口。選択だけでは値を変更しない。素材・再生設定と演出全項目の表示入口も含む。
- 確認: VisualEditor.swiftのrefreshFilterとdocs/CLIP_INSPECTOR.md。コード変更・実行中処理・障害なし。変更ファイルはPROGRESS.mdのみ。ビルド不要。
- 次: ユーザーへ役割を説明する。

# チェーンのバイパス配置（完了）

- 最終更新: 2026-11-23 JST。要件: 「チェーンをバイパス」を「＋ 演出を追加」の隣へ移動。
- 方針: 既存コントロールを見出し行へ移し、不要な単独行追加ループを整理する。
- 実装/整理: 見出し行を「追加演出・追加ボタン・バイパス・区間外表示」の順へ変更。単独要素になった一覧追加ループを直接追加へ整理。
- 変更: ImageEffectsEditor.swift、docs/CLIP_INSPECTOR.md、AGENTS.md、PROGRESS.md。
- 検証: AppLifecycleTests/InspectorFilterTests計13件すべて成功（/tmp/my-movie-bypass-header-tests.log）。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功。最新dist/MV Studio.app生成・署名済み（/tmp/my-movie-bypass-header-build.log）。
- 次: 最新アプリを再起動して利用する。手動GUI未確認。実行中処理・今回の未解決障害なし。

# 演出パラメータの表示維持（完了）

- 最終更新: 2026-11-23 JST。要件: 演出チェーンの同じ演出をクリックしてもパラメータを閉じない。
- 方針: 選択演出の詳細は常時表示し、不要な開閉状態と矢印を除去。既存変更を保持。
- 実装/整理: ImageEffectsEditor/EffectChainListの開閉状態と矢印・表示分岐を削除。関連テストとdocs/EFFECT_CHAIN、EFFECT_CHAIN_DRAG、AGENTSを現仕様へ更新。
- 変更: ImageEffectsEditor.swift、EffectChainList.swift、EffectChainDragTests.swift、EffectCategoryTests.swift、docs/EFFECT_CHAIN.md、docs/EFFECT_CHAIN_DRAG.md、AGENTS.md、PROGRESS.md。
- 検証: 関連18件＋カテゴリ/再クリック回帰試験3件すべて成功（/tmp/my-movie-effect-details-tests.log、/tmp/my-movie-effect-details-category-tests.log）。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成・署名済み（/tmp/my-movie-effect-details-build.log）。
- 次: 最新アプリを再起動して利用する。手動GUI未確認。実行中処理・今回の未解決障害なし。

# 再生・停止ボタンの移動（完了）

- 最終更新: 2026-11-23 JST。要件: シークバーの右、現在時間/トータル時間の左へ再生・停止ボタンを移動。
- 現在: App.swiftのtransport行で順序を指定していることを確認。既存の未コミット変更を保持し、配置だけ修正する。
- 実装/整理: transportの既存コントロールの順序だけを変更。重複や不要コードは追加せず、既存の再生/シーク経路を共有。AGENTSへ配置仕様を記録。
- 検証: AppLifecycleTests 2件成功（/tmp/my-movie-transport-tests.log）。git diff --check成功。
- ビルド: 制限環境のdsymutil権限エラー後、許可環境で./scripts/build-app.sh成功。最新dist/MV Studio.app生成・署名済み（/tmp/my-movie-transport-build.log）。
- 変更: App.swift、AGENTS.md、PROGRESS.md。
- 次: 最新アプリを再起動して利用する。手動GUI未確認。実行中処理・今回の未解決障害なし。

# 追加演出の操作配置（完了）

- 最終更新: 2026-11-23 JST。要件: 追加演出の有効/削除ボタンを廃止し、演出を追加だけ見出し横へ移動。
- 実装/整理: 追加ボタンを見出しと同じ行へ移動し、有効/削除ボタン・専用アクション・状態更新・旧ツールバーを削除。チェーンの切替/削除経路は維持。既存変更を保持。
- 変更: ImageEffectsEditor.swift、docs/CLIP_INSPECTOR.md、AGENTS.md、PROGRESS.md。
- 検証: InspectorFilterTests/AppLifecycleTests/EffectChainTests計24件すべて成功（/tmp/my-movie-effects-header-tests.log）。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功。最新dist/MV Studio.app生成・署名済み（/tmp/my-movie-effects-header-build.log）。
- 次: 最新アプリを再起動して利用する。手動GUI未確認。実行中処理・今回の未解決障害なし。

# クリップ出力の説明削除（完了）

- 最終更新: 2026-11-23 JST。要件: 追加演出の「↓ クリップ出力（不透明度）」を削除。
- 実装/整理: 説明ラベルの定義と配置参照を削除。仕様書・AGENTSも更新し、不要な参照がないことを確認。既存変更を保持。
- 変更: ImageEffectsEditor.swift、docs/EFFECT_CHAIN.md、AGENTS.md、PROGRESS.md。
- 検証: git diff --check成功。表示ラベルのみの削除のためテスト追加なし。
- ビルド: ./scripts/build-app.sh成功。最新dist/MV Studio.app生成・署名済み（/tmp/my-movie-remove-output-label-build.log）。
- 次: 最新アプリを再起動して利用する。手動GUI未確認。実行中処理・今回の未解決障害なし。

# 追加演出の見出し整理（完了）

- 最終更新: 2026-11-23 JST。要件: 追加演出の全体折りたたみを廃止し「追加演出」の見出しだけにする。「素材・基本変形 ↓ 上から下へ適用」を削除。
- 実装/整理: 見出しをラベル化し、全体の開閉状態・操作・表示分岐を削除。演出個別の詳細開閉は維持。既存変更を保持。
- 変更: ImageEffectsEditor.swift、ShapeTests.swift、UndoTests.swift、docs/CLIP_INSPECTOR.md、docs/EFFECT_CHAIN.md、AGENTS.md、PROGRESS.md。
- ビルド: 制限環境のdsymutil権限エラー後、許可環境で./scripts/build-app.sh成功。最新dist/MV Studio.app生成・署名済み（/tmp/my-movie-effects-heading-build.log）。
- 検証: 関連32件中30件成功。ShapeTestsの旧「直下段のマスクを設定」ボタン参照とUndoTestsの旧scene.bpm参照の2件は既存UI変更との不一致で失敗（/tmp/my-movie-effects-heading-tests.log）。Metal関連の制限環境エラーは許可環境で解消。git diff --check成功。
- 次: 最新アプリを再起動して利用する。手動GUI未確認。上記の既存テスト参照不一致が残る。実行中処理なし。

# 直下段マスクのガイド表示切替（完了）

- 最終更新: 2026-11-23 JST。要件: 直下段マスクにアウトライン表示チェックボックスを追加。
- 方針: 初期ONのプレビュー専用UI状態とし、保存モデル/MP4/マスク効果から独立させる。
- 実装/整理: 独立カテゴリにチェックボックスを追加し、既存編集通知と分けてPreviewViewのフレーム無効化へ接続。MetalSceneRendererで直下段ガイドだけを切り替える。状態は起動時ON、マスク設定/履歴/MP4と独立。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-mask-guide-build.log）。最新dist/MV Studio.app生成・署名検証成功。
- 検証: EffectChainTests/AppLifecycleTests/InspectorFilterTests計24件成功（/tmp/my-movie-mask-guide-tests.log）。初期ON/ON-OFF通知/モデル非変更の回帰試験を追加。git diff --check成功。
- 変更: ImageEffectsEditor/VisualEditor/App/PreviewView/MetalSceneRenderer、EffectChainTests、docs/SHAPES_AND_MASKS、AGENTS、PROGRESS。
- 次: 最新アプリを再起動してチェックボックスを利用する。手動GUI確認は未実施。実行中処理・未解決障害なし。

# マスクガイドのMP4出力確認（完了）

- 最終更新: 2026-11-23 JST。要件: 直下段マスクのアウトラインがMP4に表示されるか確認。
- 確認: MetalSceneRendererは!video時だけguidePipelineでガイドを描画。VideoExporterはvideo: trueで呼び出すためアウトラインは出力しない。マスク効果そのものは出力する。仕様書とも一致。
- コード変更なし、ビルド不要。実MP4の追加検証は未実施。実行中処理・障害なし。次: 確認結果を回答する。

# 直下段マスク寸法の表示倍率（完了）

- 最終更新: 2026-11-23 JST。要件: 幅/高さの表示を内部値の1/10にし、操作増分を内部値で10倍にする。
- 方針: numericの既存10倍単位変換を共用。内部px・保存・描画は維持し、表示1単位=10pxにする。
- 実装/整理: numericの既存10倍単位変換へbelowMaskWidth/Heightを追加。重複変換は作らず、直接入力/ドラッグ/初期化/範囲を共有。仕様とAGENTS更新。
- 検証: EffectChainTests/InspectorFilterTests計22件成功（/tmp/my-movie-mask-size-tests.log）。表示1/10・通常ドラッグ+10px・直接入力×10・初期化を確認。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-mask-size-build.log）。最新dist/MV Studio.app生成・署名検証成功。
- 変更: ImageEffectsEditor.swift、EffectChainTests.swift、docs/SHAPES_AND_MASKS.md、AGENTS、PROGRESS。既存変更を保持。
- 次: 最新アプリを再起動し、直下段マスクの幅/高さを操作する。手動GUI確認は未実施。実行中処理・未解決障害なし。

# 直下段マスクのカテゴリ移動（完了）

- 最終更新: 2026-11-23 JST。要件: 追加演出内の直下段マスクをクリップタブ最下部の独立カテゴリへ移動。
- 方針: 既存の設定・数値・自動化・保存経路を共有し、表示先と有効/削除操作を分離する。既存変更を保持。
- 実装/整理: belowMaskSectionをVisualEditorの最終カテゴリとして配置。既存数値欄を移動し、有効/削除を専用操作へ分離。チェーン出力のマスク表示を除去し、項目ジャンプ先も独立カテゴリへ更新。README/仕様/AGENTSを更新。
- 検証: 最終整理後のEffectChainTests/VisualEditorTests/AppLifecycleTests/InspectorFilterTests計28件成功（/tmp/my-movie-mask-category-tests.log）。独立表示・有効/削除の回帰試験を追加。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-mask-category-build.log）。最新dist/MV Studio.app生成・署名検証成功。
- 変更: ImageEffectsEditor.swift、VisualEditor.swift、EffectChainTests.swift、README、docs/SHAPES_AND_MASKS.md、docs/EFFECT_CHAIN.md、docs/CLIP_INSPECTOR.md、AGENTS、PROGRESS。
- 次: 最新アプリを再起動し、クリップタブ最下部の「直下段のマスク」を利用する。手動GUI確認は未実施。実行中処理・未解決障害なし。

# マスク操作の違いの確認（完了）

- 最終更新: 2026-11-23 JST。要件: 直下段マスクと「演出を追加 > このクリップのマスク」の重複有無を確認。
- 確認: ImageEffectsEditor/EffectChainとdocs/SHAPES_AND_MASKS.mdを照合。前者は直下1段の完成結果、後者は自クリップのチェーン内でその位置までの結果に作用。独立して併用可能。表示名は「最下段」ではなく「直下段」。
- コード変更なし、ビルド不要。次: 違いを説明し、UI変更は追加指示時に実施する。未解決障害・実行中処理なし。

# 素材と配置のレイヤー欄削除（完了）

- 最終更新: 2026-11-23 JST。要件: レイヤー選択欄を削除し、上下ドラッグで段移動する。
- 実装/整理: レイヤー欄・候補生成・選択同期を削除。時刻確定はapplyTimingEditへ改名し所属段を維持。1行だけになった時刻欄の不要な縦コンテナを除去。仕様書/AGENTS更新、既存変更を保持。
- 検証: 整理後VisualEditorTests/AppLifecycleTests/VariableLayerTests/VisualTrackTests計20件成功（/tmp/my-movie-remove-layer-field-tests.log）。上下ドラッグの時刻維持/衝突拒否/取消を含む。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-remove-layer-field-build.log）。最新dist/MV Studio.app生成・署名検証成功。
- 変更: VisualEditor.swift、docs/CLIP_INSPECTOR.md、docs/IMAGE_TIMELINE.md、docs/VARIABLE_VISUAL_LAYERS.md、AGENTS、PROGRESS。
- 次: 最新アプリを再起動して利用する。手動GUI確認は未実施。実行中処理・未解決障害なし。

# 素材と配置の操作メニュー（完了）

- 最終更新: 2026-11-23 JST。要件: 見出し横の三メニューへ配置/削除/素材変更を集約。
- 調査: 配置操作はchooseImage/importFileへ接続済みで未使用ではないため維持。既存未コミット変更を保持。
- 実装/整理: InspectorSection.headingAccessoryを追加し、3操作をプルダウンへ移動。不要なボタン行・ボタン参照を削除し、編集可否をメニュー項目へ反映。README/仕様/AGENTS更新。
- 検証: VisualEditorTests/AppLifecycleTests計6件成功（/tmp/my-movie-placement-menu-tests.log）。制限環境のペーストボード失敗は許可環境で解消。git diff --check成功。
- ビルド: 制限環境のdsymutil失敗後、許可環境で./scripts/build-app.sh成功（/tmp/my-movie-placement-menu-build.log）。最新dist/MV Studio.app生成・署名検証成功。
- 変更: VisualEditor.swift、InspectorSection.swift、README、docs/IMAGE_TIMELINE.md、docs/CLIP_INSPECTOR.md、AGENTS、PROGRESS。
- 未実施: 手動GUIでのメニュー選択。実行中処理・未解決障害なし。次: 最新アプリを再起動して見出し横の三メニューを利用する。

# プロジェクト設定タブ（完了）

- 最終更新: 2026-11-23 JST。要件: BPM・拍開始・素材管理・音声選択（「温泉選択」と解釈）・MP4出力を設定タブへ集約。
- 方針: 右インスペクターへ4番目のタブを追加し、直前のタイムラインを保持。出力形式も移動し、進捗/キャンセルは全タブで表示。
- 現状: 構成と既存変更を確認。素材管理は取り外されたクリップview.windowに依存するため、共通timeline.windowで開くよう修正する。
- 完了: 4番目の設定タブ、4カテゴリへの操作移動、共通領域整理、素材管理のシート親修正、README/ARCHITECTURE/AGENTS更新。
- 整理: 既存InspectorSectionと数値欄/保存/履歴経路を再利用し、旧素材管理ボタン・共通設定列を除去。操作群の命名を用途に合わせた。
- 検証: 関連8件成功（AppLifecycleTests/VisualEditorTests/DragValueFieldTests、/tmp/my-movie-project-settings-tests.log）。4タブの最小配置、選択/タイムライン維持、設定タブからの素材管理シート表示、数値欄を確認。制限環境のペーストボード試験失敗はmacOSサービスへアクセス可能な環境で解消。最小高さの試験はプレビューとインスペクター両方の最小サイズを許容するよう更新。
- 最終検証: 整理後AppLifecycleTests 2件成功（/tmp/my-movie-project-settings-final-tests.log）。設定画面PNGを目視確認（/tmp/my_movie-knob-project.png）。数値入力確定はスペクトラムと同じフォーカス解除経路へ整理。
- ビルド: 制限環境のdsymutil失敗後、許可環境で./scripts/build-app.sh成功（/tmp/my-movie-project-settings-build.log）。最新dist/MV Studio.app生成、署名検証・git diff --check成功。
- 変更: App.swift、PlacementEditor.swift、VisualEditor.swift、AppLifecycleTests.swift、README、docs/ARCHITECTURE.md、AGENTS、PROGRESS。既存未コミット変更を保持。
- 未実施: 実音声による手動GUI/MP4出力（出力実装の変更なし）。実行中処理・未解決障害なし。次: 最新アプリを再起動して「プロジェクト設定」タブを利用する。

# 同一レイヤーのクロスフェード（完了）

- 最終更新: 2026-11-23 JST。要件: 重なり全体で透過ブレンドと対称S字の交差線。画像/動画/Spine/空クリップ、順方向ペアのみ、保存v21/読込v18〜21。
- 実装完了: LayerCrossfadeの区間検証/係数、同段2ソース取得、完成RGBA加重和、所有マスク混合、交差線・左右選択/端トリム・ツールチップ・仮変更/取消、v21移行。既存未コミット変更は保持。
- 整理完了: PreparedLayerとcomposeへ段合成を分離。動画sourceキャッシュをクリップ別へ整理。追加中間面は全段共通1枚を順次再利用しGPU完了まで保持。文字の表示範囲を重なり中央で分割。
- 変更: LayerCrossfade.swift/CrossfadeTests.swift/v21.json新規、VisualTrack/VisualEditor/TimelineView/MetalSceneRenderer/Scene.metal/ProjectFile/ProjectMigrator、既存配置/移行/LFO/演出試験、README/関連仕様/AGENTS/PROGRESS。
- 検証: 関連62件成功（/tmp/my-movie-crossfade-related.log）。整理後34件は外部Spineサンプル未指定1件skip・失敗なし（/tmp/my-movie-crossfade-final-tests.log）。最終調整後17件成功（/tmp/my-movie-crossfade-polish-tests.log、新規CrossfadeTestsは11件）。
- 確認内容: 配置・係数・履歴・保存/移行、RGBA/透過/加算光の画素比較、段間マスク、操作/取消、両動画の独立時計、4種類の混在素材、2動画MP4全12フレーム一致、50段100有効クリップの検証。交差線の描画PNGを目視確認（/tmp/my-movie-crossfade-timeline.png）。
- ビルド: 初回は制限環境のdsymutilで失敗後、許可環境で./scripts/build-app.sh成功（/tmp/my-movie-crossfade-build.log）。最終コードから最新dist/MV Studio.appを生成。署名検証・同梱シェーダー一致・git diff --check成功。
- 未検証: 実ユーザー素材での手動GUI、長時間/50段同時描画の性能。3段480x270混合はCPU約3.8ms/GPU約2.4ms、追加面1,036,800bytes。外部Spine受入サンプルは未指定。
- 次: 最新アプリを再起動し、同じ段のクリップを前後に重ねて利用する。未解決障害・実行中の処理なし。

# 歌詞の光彩色（完了）

- 最終更新: 2026-11-22 JST。要件: 歌詞の光彩の色を指定可能にする。
- 方針: 光彩カテゴリへ色選択を追加し、glowColorを保存/プリセット/共通描画へ接続。未指定は白。既存変更は保持。
- 完了: LyricsTrack/LyricsStyle.glowColor、光彩色UI、旧JSONの白補完、共通描画へ接続。プリセット適用時は色パネルを解除し、復元時の色欄も同期。
- 整理: 既存RGBColor・LyricsStyleキャッシュ・変更通知を共有し、アウトラインの色と独立して保存する。
- 検証: 関連9件成功（/tmp/my-movie-lyric-glow-color-tests.log）。赤/青の描画像素、モデル/プリセット保存復元、旧JSON、不正色、色欄の通知/復元/無効化を確認。git diff --check成功。
- 変更: Lyrics.swift、LyricsEditor.swift、LyricsTests.swift、LyricsEditorTests.swift、PresetStoreTests.swift、README、docs/TIMELINE.md、AGENTS、PROGRESS。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-lyric-glow-color-build.log）。最新dist/MV Studio.app生成・署名検証成功。
- 次: 最新アプリを再起動して「歌詞 → 光彩 → 色」を利用する。手動GUI・MP4の色画素比較は未実施。実行中処理・未解決障害なし。

# 歌詞タイムラインの追加と編集操作（完了）

- 最終更新: 2026-11-22 JST。要件: ダブルクリック/右クリックで歌詞追加、右クリック/⌘Cでコピー、⌘V貼付、⌘D複製。
- 調査: コピー/貼付/複製はPlacementEditor/StudioWindow/TimelineViewに歌詞対応済み。既存変更を保持し、新規追加を共通の歌詞追加経路へ接続する。
- 完了: 空白ダブルクリック/右クリックからクリック時刻で歌詞を追加。共通追加処理に集約し、スナップ/区間検証/選択/保存/履歴の既存経路を共有。メニュー表示だけではシークしない。
- 整理: 時刻指定追加とボタン追加の重複を避け、追加候補判定を共通化。メニュー実行時も編集可否と空白を再確認する。既存コピー/貼付/複製は重複実装せず共有。
- 検証: 関連24件成功（/tmp/my-movie-lyric-actions-tests.log）。新規イベント試験でダブルクリック/メニュー追加、右クリックコピー、⌘C/V/D、処理中の禁止を確認。既存重なり/曲末拒否とドラッグ/スナップも成功。初回コンパイルのaddClipセレクター曖昧性はヘルパー名を分けて解消。
- 変更: LyricsEditor.swift、TimelineView.swift、ClipShortcutTests.swift、README、docs/TIMELINE.md、AGENTS、PROGRESS。
- 最終検証: 整理後のClipShortcutTests 3件成功（/tmp/my-movie-lyric-actions-final-tests.log）。./scripts/build-app.sh成功（/tmp/my-movie-lyric-actions-build.log）、最新dist/MV Studio.app生成済み。署名検証・git diff --check成功。
- 次: 最新アプリを再起動して歌詞タイムラインの空白ダブルクリック/右クリックを利用する。手動GUIは未実施。実行中処理・未解決障害なし。

# 歌詞の光彩幅（完了）

- 最終更新: 2026-11-22 JST。要件: アウトラインとは独立した光彩（ぼかし）の幅。
- 方針: 白い光彩、1080p基準0〜50px、初期0。共通数値欄、保存/プリセット/Undo/共通描画へ接続。既存未コミット変更を保持。
- 完了: モデル/旧JSONの0px補完/プリセット/数値欄/共通描画を接続。整理で既存の編集通知・LyricsStyleキャッシュ・描画経路を共有し重複を抑制。
- 検証: LyricsTests/LyricsEditorTests/PresetStoreTestsの7件成功（/tmp/my-movie-lyrics-glow-tests.log）。光彩の画素面積、アウトラインとの独立、保存往復、旧JSON、範囲、数値入力/初期化を確認。git diff --check成功。
- ビルド: 制限環境のdsymutilで失敗後、許可環境で./scripts/build-app.sh成功（/tmp/my-movie-lyrics-glow-build.log）。最新dist/MV Studio.app生成、署名検証成功。実行中処理・未解決障害なし。
- 次: 最新アプリを再起動し、歌詞の「光彩」で幅を調整する。
- 変更: Lyrics.swift、LyricsEditor.swift、LyricsTests.swift、LyricsEditorTests.swift、README、docs/TIMELINE.md、AGENTS、PROGRESS。
- 未実施: 手動GUI・光彩を含むMP4の画素検証。

# 同一レイヤーのクロスフェード（仕様提案完了・未実装）

- 最終更新: 2026-11-22 JST。要件: 同段クリップの重なり時間による透過ブレンドと添付例の交差曲線。実装依頼ではない。
- 完了: docs/CLIP_CROSSFADE.mdへ区間・対称S字・完成RGBA混合・包含/3重拒否・選択/端操作・取消・マスク・保存v21案・影響範囲・受入条件を記録。
- 調査: 現行の重複禁止、素材provider、Metalの単一マスク所有者判定、プレビュー静止画再利用、保存v20/読込v17〜20を確認。既存未コミット変更を保持。
- 整理: 混合率と既存不透明度を分離し、派生区間を保存しない。交差線と映像を共通評価、段間マスクも両所有クリップから評価する仕様へ整理。
- 変更: docs/CLIP_CROSSFADE.md新規、docs/ARCHITECTURE.md、AGENTS.md、PROGRESS.md。
- 検証: 仕様を現行コードと照合。文書のみのためコード試験とアプリ生成は対象外。git diff --check成功。
- 未解決: 実装・実機検証は未着手。対称S字/重複制限などは提案でありユーザー確定要件ではない。実行中処理なし。
- 次: 実装依頼時は共通配置検証と保存v21境界から着手し、合成・操作・整理・試験後にアプリを生成する。

# プレビューとタイムラインの境界色（完了）

- 最終更新: 2026-11-22 JST。要件: ドラッグ可能な境界ラインを少し目立つ色にする。
- 状態: AGENTS/PROGRESSとTimelineDividerを確認。既存の未コミット変更を保持。
- 方針: 境界線を控えめな水色、中央のつまみを明るい水色へ調整する。
- 変更: Sources/MVStudio/TimelineDivider.swift、PROGRESS.md。
- 完了: 境界線を半透明の水色、中央つまみを明るい水色へ変更。整理フェーズで描画処理の責務・重複を確認し、色指定2箇所の変更に限定。
- 検証: git diff --check・署名検証成功。色のみの低影響変更のため新規テストは追加せず、GUI目視は未実施。
- ビルド: 初回は制限環境のdsymutilで失敗。許可環境で./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（ログ: /tmp/my-movie-divider-color-build.log）。
- 次: 最新アプリを再起動して利用する。
- 未解決障害・実行中処理なし。

# 変更のみ表示のチェックボックス化（完了）

- 最終更新: 2026-11-22 JST。要件: 「変更のみ」のチェックボックスをONで変更項目だけ、OFFですべて表示する。
- 状態: AGENTS/PROGRESSと前回のフィルター実装を確認。既存未コミット変更を保持。
- 方針: 既存の判定・保存・編集維持を共有し、切替UIと既存試験・説明を更新する。
- 完了: 切替UIをNSButtonのチェックボックスへ置換。ON/OFFの判定・保存復元・「すべて表示」操作をstateへ統一し、既存試験/README/仕様/AGENTSを更新。
- 整理: セグメント番号による参照を除去し、既存のフィルター処理を共有。不要な互換処理なし。
- 検証: 関連20件成功（/tmp/my-movie-filter-checkbox-tests.log）、git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-filter-checkbox-build.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strict成功。
- 変更: VisualEditor.swift、InspectorFilterTests.swift、README、docs/CLIP_INSPECTOR.md、AGENTS.md、PROGRESS.md。
- 次: 最新アプリを再起動して利用。実行中処理・未解決障害なし。

# 変更項目フィルターの実装（完了）

- 最終更新: 2026-11-22 JST。ユーザーがdocs/CLIP_INSPECTOR.md第10節の実装を承認。
- 要件: クリップタブにすべて/変更のみ、初期値差分と保持自動化の判定、未変更項目の呼出、編集中の表示維持、追加直後の演出詳細、UI設定保存。
- 現状: 前回のクリップタブとv20の渦巻きぼかしは完了・git作業ツリーは開始時クリーン。AGENTS/PROGRESSと現行編集経路を確認。
- 方針: 共通の差分判定を追加し、共有対象メニューを再利用。まずクリップタブに適用する。
- 実装: 固定表示列/初期値差分/保持自動化/演出詳細/未変更項目と素材再生設定の呼出/追加直後の詳細/入力中保持/UI設定保存を接続。
- 初回検証: 新規9件と既存7件の計16件成功（/tmp/my-movie-filter-tests.log）。試験のprivateメソッド直接参照、動画fixtureの素材登録不足を修正して成功。
- 整理中: 表示復元を共通クラスへ分離、再生設定の判定を専用メソッドへ整理、Undo後の有効な編集対象を保持。
- 広域検証: 関連48件成功（/tmp/my-movie-filter-related-final.log）。新規11件で直接入力のfield editor/カーソル維持、演出追加直後の詳細、色、固定表示列、450pt幅も確認。
- 初回広域試験: 制限環境のペーストボード/動画不可と、直接入力試験のReturn確定不足を確認。試験操作を実操作に合わせ、macOSサービス環境で48件成功。隠した動画欄を再表示しても無効状態が残る実装箇所も修正・検証済み。
- 目視: /tmp/my-movie-filter-inspector.pngで固定の表示列、片側だけのXY、初期値項目の省略、演出一覧を確認。
- 整理: フィルター非表示復元の共通化、再生設定判定の分離、重複選択通知・不要な無効化・重複判定を削除。消滅項目の一時表示も破棄する。
- 文書: README/CLIP_INSPECTOR/AGENTSを実装状態へ更新。歌詞・スペクトラムのフィルターは対象外。
- 最終検証: 整理後の66件成功（/tmp/my-movie-filter-final-tests.log）。新規11件に加え最小ウィンドウ、履歴、入力、LFO/音楽同期、図形/渦巻きの演出UIとMP4回帰も成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-filter-build.log）。最終コードから最新dist/MV Studio.app生成済み。codesign --verify --deep --strictとgit diff --check成功。
- 変更: InspectorFilter.swift/InspectorFilterTests.swift新規、VisualEditor/ImageEffectsEditor/PlacementEditor/DragValueField、README/docs/CLIP_INSPECTOR/AGENTS/PROGRESS。
- 次: 最新appを再起動し「クリップ → 表示 → 変更のみ」を利用する。実素材での手動GUI操作は未実施。実行中のテスト/ビルド・未解決障害なし。

# 渦巻き粒子の周囲ぼかし（完了）

- 最終更新: 2026-11-22 JST。要件: 標準粒子の周囲ぼかしの幅と強さを追加。
- 方針: 幅0〜200px・強さ0〜200%、新規初期8px/100%。芯と周囲光を別評価し、画像方式では入力を無効化。共通キー/LFO/同期、保存v20/読込v17〜20。
- 状態: 最新のAGENTS/PROGRESSとクリップインスペクター変更を確認。既存未コミット変更は保持。
- 完了: 11数値の共通定義へ幅/強さを追加、標準粒子の芯と周囲光を同じクワッドで描画。画像方式は入力無効。v20/読込v17〜20、旧payloadへ0px/100%補完、v20固定fixtureを追加。
- 検証: 関連51件成功（/tmp/my-movie-spiral-glow-tests.log）。専用11件、UIの入力/取消/初期化/画像無効、キー/LFO/同期、幅/強さの画素比較、旧版移行/新項目拒否、MP4比較を含む。画像/tmp/my-movie-spiral-glow.pngを目視確認。
- 整理: 数値定義/検証/初期値は既存fieldsへ一元化。追加の描画パスなし。UI無効判定は既に取得した外観を再利用。
- 整理後試験: 関連33件成功（/tmp/my-movie-spiral-glow-final-tests.log）。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-spiral-glow-build.log）。最新dist/MV Studio.app生成済み。署名検証・同梱シェーダー最終ソース一致・git diff --check成功。
- 変更: SpiralParticles/ImageAnimation/EffectChain/ImageEffectsEditor/MetalSceneRenderer/Scene.metal/ProjectFile/ProjectMigrator、SpiralParticlesTests/ProjectMigrationTests/EffectChainTests/GradientBackgroundTests、v20.json新規、保存形式と関連仕様/README/AGENTS/PROGRESS。既存未コミット変更を保持。
- 次: 最新appを再起動し、渦巻き粒子の「ぼかしの幅」「ぼかしの強さ」を使用する。実行中処理・未解決障害なし。実素材を使う手動GUI検証は未実施。

# 右側パラメータの変更項目フィルター（提案完了・未実装）

- 最終更新: 2026-11-22 JST。
- 要件: 右側で変更したパラメータだけを表示するUIを検討。実装依頼ではない。
- 状態: 現行InspectorSection、基本変形、追加演出、共有自動化対象と既存クリップタブ設計を確認。
- 方針: 全項目/変更のみの切替、初期値との差分と自動化設定による判定、編集対象保持、新規項目への入口を設計する。
- 変更: PROGRESS.md。既存の未コミット実装と進行中記録は保持し、操作しない。
- 完了: docs/CLIP_INSPECTOR.md第10節に判定・表示・編集維持・例外・保存・受入条件を追記。AGENTS.mdに提案の所在を記録。
- 整理: 未保存との差分と区別し、再生評価値で判定しない。既存共有対象メニューを再利用する。
- 検証: 現行UI構造との整合を確認。文書のみでコード試験・アプリ生成は対象外。
- 次: 実装依頼時に共通判定と表示制御を追加し、入力/履歴/レイアウトを検証してアプリ生成。今回開始した実行中処理なし。

# クリップタブと共有編集対象（完了）

- 最終更新: 2026-11-22 JST。ユーザーがdocs/CLIP_INSPECTOR.mdの実装を承認。
- 要件: 改名/固定ヘッダー/単一の自動化対象/数値・演出・レーン選択連動/未選択・削除・履歴への対応。設定作成やシークを選択の副作用にしない。
- 現状: 設計と現行選択経路を確認。既存の未コミット変更と関連29件成功を保持。
- 実装: クリップ改名、固定2行ヘッダー、共有の対象メニュー/パス/基準値/キー数/状態表示。独立ピッカー撤去、ノブ/演出/レーンからの連動、未作成レーン選択の解除、演出ごとの対象記憶、削除/発生源番号変更/履歴復元/未選択へ対応。
- 初回検証: 関連17件成功（/tmp/my-movie-clip-inspector-tests.log）、新規4件を含む。新規試験の明示self不足を修正して再検証済み。
- 広域検証: 制限環境でペーストボード/Metal不可の失敗と、発生源削除後の詳細が残る表示更新漏れを確認。更新漏れを修正し、サービス環境で関連55件成功（/tmp/my-movie-clip-inspector-related-final.log）。
- 整理: 子エディターの同一対象再選択と重複load/表示判定を除去、再生中の同じ状態文字列の再設定を抑制。InspectorSectionの定数を非隔離にしてSwift6警告を解消。右クリック/初期化でも対象を同期。
- 文書: 現行タブ名の関連説明をクリップへ統一、仕様書を実装状態へ更新。
- 最終検証: 整理後の関連55件成功（/tmp/my-movie-clip-inspector-final-tests.log）。新規6件で共有対象/選択の副作用なし/メニュー・レーン連動/削除・発生源番号/履歴・クリップ切替/固定ヘッダーを確認。描画/tmp/my-movie-clip-inspector-pinned.pngと基本表示/tmp/my-movie-inspector-visual.pngを目視確認。
- 文書追記: 別作業で追加された第10節の変更項目フィルター案と進捗は保持し、今回は第1〜9節の実装を完了対象とする。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-clip-inspector-build.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strictとgit diff --check成功。
- 変更: VisualEditor/PlacementEditor/LFOEditor/AudioModulationEditor/ImageEffectsEditor/DragValueField/StudioWindow/InspectorSection、ClipInspectorTests新規、README/関連UI仕様/AGENTS/PROGRESS。
- 次: 最新appを再起動して利用。実素材による手動GUI操作は未実施。実行中処理・未解決障害なし。第10節の表示フィルターは別提案として未実装。

# クリップタブの設計（完了・未実装）

- 最終更新: 2026-11-22 JST。要件: 「画像・演出」を「クリップ」に改名し、編集対象と共有のLFO/音楽同期を分かりやすくする案を設計。
- 調査: PlacementEditorのタブ、VisualEditorのカテゴリ/独立した対象ピッカー/タイムライン連動を確認。前回のアプリ生成と関連29件成功を保持。
- 方針: 共通のクリップ文脈、基本/演出のカテゴリ、単一の自動化対象を中心に設計。コードは変更しない。
- 完了: docs/CLIP_INSPECTOR.mdへ共通ヘッダー/カテゴリ/単一対象パス/選択遷移/条件付き表示/例外/実装箇所/受入条件を記録。ARCHITECTUREへ参照、AGENTSへ提案の所在を追記。
- 整理: 初回は内部タブを追加せず、Spine専用レーンと通常自動化を区別。モデル変更不要、選択の副作用なし、未作成項目の選択とレーン選択を分離。
- 検証: 現行の独立ピッカーとタイムライン連動、演出node所有・条件付き表示との整合を確認。文書のみでテスト/アプリ再生成は対象外。git diff --check成功。
- 次: 実装依頼時に同設計の手順で適用し、関連試験とアプリ生成を行う。実行中処理・障害なし。

# プロパティの分類・囲み・整列（完了）

- 最終更新: 2026-11-22 JST。要件: 各タブのカテゴリ分類、囲み、整列を統一。条件付き表示と設定値保持を維持する。
- 実装: 共通InspectorSectionの見出し/枠/背景/余白、画像の素材・変形・演出・自動化、歌詞の本文・書式・配置・縁取り、スペクトラムのスタイル・配置へ分類。数値幅とラベル幅を共通化。
- 検証途中: 既存関連11件成功。450pt幅の新規レイアウト試験と3タブの画像を作成・目視確認。初回新規試験はテスト側の非Optional viewへのunwrapと、NSControlのframe/整列領域の相違を修正。
- 整理: ラベル/行/数値幅をInspectorSectionへ共通化し、歌詞とスペクトラムの重複を除去。前回の表示条件と保存モデルは維持。
- 最終検証: 関連27件成功（/tmp/my-movie-inspector-sections-final-tests.log）、演出詳細の数値/取消/モード切替2件成功（/tmp/my-movie-inspector-effects-tests.log）。画像/tmp/my-movie-inspector-{visual,lyrics,spectrum}.pngを目視確認。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-inspector-sections-build.log）。既知のdsymutil制限を回避して制限外で実行。最新dist/MV Studio.app生成済み、codesign --verify --deep --strict成功。
- 変更: InspectorSection新規、VisualEditor/LyricsEditor/SpectrumEditor/ImageEffectsEditor、InspectorLayoutTests新規、AGENTS/PROGRESS。
- 次: 最新appを再起動して利用。実素材による手動GUI操作は未検証。実行中処理・未解決障害なし。

# プロパティの条件付き表示（完了）

- 最終更新: 2026-11-22 JST。ユーザーが条件付き表示による整理を承認。
- 対象: LFO詳細/同期詳細/グラフ設定/粒子画像/スペクトラム余白。モード入口と設定値を保持する。既存変更を保持。
- 実装: LFO/同期の未使用詳細、グラフ未作成時の範囲、粒子画像未使用の調整/色/合成、折れ線のバー余白を非表示。未選択時はLFO/同期パネルを省略。入口と設定は保持。
- 整理: 粒子画像の表示行を名前付き参照へ整理し、表示更新を既存load処理へ統合。
- 初回検証: 関連11件成功。最初のキャッシュ権限エラーは/tmp指定で解消。描画キャプチャは透明背景で文字の目視判定が困難、実GUI確認の代わりとはしない。
- 最終関連試験: 13件成功（/tmp/my-movie-inspector-final-tests.log）。LFOキー切替/同期の選択項目切替で詳細を省略し、設定値と確定通知回数を保持することを検証。AppLifecycle/歌詞・スペクトラム位置編集も成功。git diff --check成功。
- ビルド: 初回dsymutilのOperation not permittedで失敗（/tmp/my-movie-inspector-build.log）、権限制限外で同スクリプト再実行に成功（/tmp/my-movie-inspector-build-final.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strict成功。
- 変更: LFOEditor/AudioModulationEditor/VisualEditor/ImageEffectsEditor/ParticleAppearanceEditor/SpectrumEditor、関連2試験ファイル、AGENTS/PROGRESS。カテゴリの枠と操作メニュー集約は今回対象外。
- 次: 最新appを再起動して表示を確認。実素材での手動GUI操作は未検証。実行中処理・未解決障害なし。

# プロパティの条件付き表示の追加検討（完了・未実装）

- 最終更新: 2026-11-22 JST。要件: LFOモード時だけLFO編集を表示する方向で、不要な表示の省略とサブメニュー化を検討。
- 調査: LFOは非アクティブ時も詳細と波形を無効表示。音楽同期は未追加でも一部詳細が残る。動画/Spine専用行、拍/帯域/カスタムHz、グラデーション角度、星形専用行は既に条件付き表示。
- 提案: LFO詳細、同期未追加時の詳細、レーン未選択時のグラフ範囲、粒子画像未指定時の画像調整、折れ線時のバー余白、未選択時のクリップ編集を省略。初期化/削除/素材管理などは見つけやすいメニューへ集約。OFF状態は有効化入口と状態要約を残し、表示だけで保存設定を消さない。
- 検証: 現行ビューの表示/有効条件を確認。コード変更なし、テスト/アプリ再生成は対象外。実行中処理なし。
- 次: 実装依頼時にカテゴリ案と合わせて表示条件を確定し、編集状態/値保持/最小幅を検証する。既存作業記録・未コミット変更を保持。

# 右側プロパティの整理検討（提案完了・未実装）

- 最終更新: 2026-11-22 JST。要件: 右側プロパティの煩雑な並びを、カテゴリ見出し・囲みなどで整理する方法を検討。
- 現状: VisualEditor・ImageEffectsEditor・LyricsEditor・SpectrumEditorと固定タブ/スクロール構造を確認。既存の実装完了記録と未コミット変更を保持。
- 方針: まず分類・順序・折りたたみ・対象範囲の提案をまとめる。UIコードは変更しない。
- 提案: 画像・演出を「素材と配置」「基本変形」「追加演出」「オートメーション・音楽同期」に分類。共通見出し/細い枠/余白と折りたたみを使用。演出一覧は適用順を維持し、選択演出の詳細を内側で整理する。歌詞とスペクトラムにも同じ見た目を適用。
- 検証: 現行ビューの構成と照合。コード変更なし、テスト/アプリ再生成は対象外。未解決障害・実行中処理なし。
- 次: 実装依頼時にカテゴリ共通ビューと各タブへ適用し、最小ウィンドウの配置/折りたたみ/編集状態を検証、整理後build-app.shを実行する。

# 渦巻き粒子の実装（完了）

- 最終更新: 2026-11-22 JST。ユーザーがdocs/SPIRAL_PARTICLES.mdの実装を承認。
- 完了: 外周から中心への螺旋収束、中心で縮小消失する連続循環。固定seedと相対時計で決定的に評価。9数値のキー/LFO/音楽同期、方向/色/配置変更、粒子画像4数値と素材管理、XYハンドル、トリム位相、保存/履歴/複製を共通経路へ接続。
- 保存: v19、読込v16〜19。v18→19は既存ノードを保持し新演出を自動追加しない。旧版への新payload/パラメーター混入を拒否。v15→16変換器を削除、v19固定fixtureと対応境界試験を更新。
- 整理: 螺旋描画を専用メソッドへ分離。粒子画像は共通頂点シェーダーで回転後に余白/上下を変換し、余白付き面での回転歪みを回避。粒子インスタンスはMTLBufferで渡しsetVertexBytesの4KiB制限を回避。追加の全画面中間面なし。
- 設計からの判断: 同種1ノードの既存チェーン構造を共有。複数の渦は別クリップ・別レイヤーで重ねる。仕様書とユーザーへの進捗で説明済み。
- 検証: 全体297件・外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-spiral-full.log）。整理後関連59件成功（/tmp/my-movie-spiral-final-tests.log）、専用9件を含む。軌道/時計/自動化/保存/UI取消・確定・初期化/XY/画像上下・回転・欠損/マスク/画面外ぼかし/MP4各フレーム比較を確認。
- 初回試験: 制限環境のMetal/メディア不可はサービス環境で解消。試験側の背景色仮定とキー時刻の期待値を修正。最終試験では解消。
- 画像: /tmp/my-movie-spiral-default.png、/tmp/my-movie-spiral-preview.pngを目視確認。実素材での手動GUI操作は未実施。
- 性能: 整理後1080p・200粒の1/3/10段GPU最大6.83/14.40/36.55ms、1000粒7.42/12.57/26.48ms。関連試験プロセス累積ピークRSS約362MiB。負荷とキャッシュに依存し、最小Macの保証や単体GPUメモリ量とは区別する。
- 変更: SpiralParticles.swift/SpiralParticlesTests.swift/v19.json新規。EffectChain/EffectCategory/EffectAutomation/ImageAnimation/ImageEffects/ImageEffectsEditor/MetalSceneRenderer/ParticleAppearance/ParticleImageInstances/PreviewPositionPair/ProjectFile/ProjectMigrator/Scene.metal、関連試験、README/保存形式等の関連仕様/SPIRAL_PARTICLES/AGENTS。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-spiral-build-app.log）。最新dist/MV Studio.app生成済み。codesign --verify --deep --strict、バンドル内Contents/Resources/Shaders/Scene.metalと最終ソースの一致、git diff --check成功。
- 次: 最新appを再起動し「追加演出 → 粒子・天候 → 渦巻き粒子」で利用する。実行中処理・未解決障害なし。既存未コミット変更と他作業の記録を保持。

# グラデーション変化幅の10px単位化（完了）

- 最終更新: 2026-11-22 JST。
- 要件: 変化幅の表示を1/10、同じ操作量で実際の幅を10倍変化させる。
- 方針: 既存numericの10倍変換を再利用。保存/キー/同期/描画はpx値を維持。既存未コミット変更と作業記録を保持。
- 完了: 共通numericの10倍変換へgradientWidthを追加。表示初期値192、表示値1→10px。直接入力/ドラッグ/取消/初期化を既存UI試験で確認。
- 整理: 専用変換を増やさず既存の単位変換を再利用。保存・自動化の変更は不要。
- 検証: GradientBackgroundTests 9件成功（/tmp/my-movie-gradient-width-tests.log）、git diff --check成功。
- 変更: ImageEffectsEditor.swift、GradientBackgroundTests.swift、docs/GRADIENT_BACKGROUND.md、AGENTS.md、PROGRESS.md。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-gradient-width-build.log）。最新dist/MV Studio.appを生成、codesign --verify --deep --strict成功。
- 次: 最新appを再起動して利用する。実行中処理・未解決障害なし。

# 渦巻き収束粒子の設計（完了・未実装）

- 最終更新: 2026-11-22 JST。要件: 添付図を参考に、粒子が回転しながら中央へ収束する演出を設計する。
- 完了: docs/SPIRAL_PARTICLES.mdへ外周から中心への螺旋、中心での縮小消失と連続循環、提案設定値、決定的な時刻評価、既存粒子画像/演出チェーン/自動化/保存への接続、実装順と受入条件を記録。
- 整理: 旋回と画像自転、収束時間と演出速度、連続循環と一斉収束を区別。自動化による位相ジャンプを明記。現行ソースの保存v18変更中に合わせ、新形式番号は実装時に確定する。
- 変更: docs/SPIRAL_PARTICLES.md新規、docs/IMAGE_EFFECTS.md参照、AGENTS.md知見、PROGRESS.md。本作業以外の未コミット変更とLFO作業記録を保持。
- 検証: 既存チェーン/粒子画像/時計仕様との整合、git diff --checkを確認。文書のみのためテスト・アプリ再生成は対象外。
- 未解決: 実装未着手。連続発生方式・設定範囲・初期値は提案。実行中処理なし。
- 次: 実装依頼時にモデル/描画/UI/自動化/保存を接続し、整理・試験・build-app.shを実施する。

# LFOオートメーション実装（完了）

- 最終更新: 2026-11-22 JST。ユーザーがdocs/LFO_AUTOMATION.mdの実装を承認。
- 完了: 項目別キー/LFO切替と休止側保持、Hz/通常・付点・3連の27周期、Tilt/Curve/Amount/Bipolar/位相/曲・クリップ時計。基準値→LFO→音楽同期→物理範囲→丸めを共通評価し、ノード所有/トリム/削除/複製/ロック/保存v18を接続。
- UI: LFOEditorのDragValueFieldと波形見本、レーンの右クリック切替とLFO線/高密度帯表示。空白クリックはキー追加・シークを行わない。ドラッグ仮反映/取消/1回確定、Undo/Redo。
- 整理: 表示範囲をautomationRangesへ一意に保存。ImageCurveは一時編集表現。キーの参照/トリム/複製で全カーブ再生成を避け、BeatTimingの秒換算を共有。LFOと音楽同期を合成したグラフも8192点予算と帯表示を共有。数値/演算オーバーフローを検証。
- 検証: 全体287件・外部Spine1件スキップ・失敗0（/tmp/my-movie-lfo-full.log）。整理後関連49件成功（/tmp/my-movie-lfo-refactor.log）。最終LFO/音楽同期/コピー22件成功、LFO専用12件を含む（/tmp/my-movie-lfo-final-tests.log）。各MP4フレームと共通描画の一致を確認。git diff --check成功。
- 検証途中: 制限環境のMetal/NSFileCoordinator不可はサービス環境で解消。新規MP4試験のAVAssetReaderが別AVAssetを使った問題は試験を修正し解消。
- 画像: /tmp/my-movie-lfo-inspector.pngを確認。AppKitコントローラー操作と描画を試験し、実素材を使う手動GUI操作は未実施。
- 変更: LFOAutomation.swift/LFOEditor.swift/LFOAutomationTests.swift/v18.json新規。VisualTrack/EffectChain/ImageAnimation/AudioModulation/DragValueField/VisualEditor/ImageEffectsEditor/TimelineView/PlacementEditor/App/ProjectFile/ProjectMigrator、関連試験、README/関連仕様/AGENTS。
- 保存: v18、読込v15〜18。旧curvesと範囲を読込境界で変換し、バックアップ後に保存する。v14以前と旧版へのLFO混入は拒否。既存未コミット変更と他作業の記録は保持。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-lfo-build-app.log）。最新dist/MV Studio.appを生成し、codesign --verify --deep --strictとgit diff --check成功。今回の実行中処理・未解決障害なし。
- 次: 最新アプリを再起動し、画像・演出インスペクターの「オートメーション」で対象項目→LFOを選び、Amountを増やして利用する。

# グラデーション背景の実装（完了）

- 最終更新: 2026-11-21 JST。ユーザーがdocs/GRADIENT_BACKGROUND.mdの設計で実装を承認。
- 完了: 2色、直線/円形、A→B/A→B→A、中心XY・位置・幅・角度・偏り・不透明度。7数値の共通キー/音楽同期、XYハンドル、偏りカーブ/色見本、色交換と円形の「中心から外へ」、自動保存/履歴/複製/MP4を接続。
- 合成: 線形sRGBのpremultiplied背景をdestination alphaで前段面の背後へ合成し、alpha0加算光を保持。4点の画素内評価、映像外の余白は透明。空クリップの既定単色背景は自動変更せず、前段にあれば案内を表示する。
- 保存: v17保存/v14〜17読込。v16→17は既存ノードを保持。旧版への新payload/パラメーター混入を拒否し、v13→14変換器を削除。v17固定fixtureと境界試験を追加。
- 整理: 数値定義/範囲/既定値をモデルへ集約。有効状態表示をノード共通参照へ統合。色変更セッションのUUIDを確定通知中だけ履歴へ渡し、他操作を巻き込まない。追加の描画中間面は使わない。
- 検証: 全体278件・外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-gradient-full.log）。整理後24件も成功（/tmp/my-movie-gradient-final-check.log）。新規9件でCPU/Metal参照、全形状/並び/角度/偏り、coverage/padding、キー/音楽同期/トリム、UI取消/確定/色セッション履歴、XY/複製/削除、保存境界、MP4全フレームを確認。
- 画像: /tmp/my-movie-gradient-preview.png、profile.png、ring.png、band.png（後3つも同じmy-movie-gradient-接頭辞）を目視確認。手動GUIで実素材を使う操作は未実施。
- 性能: 整理後1080p 1/3/10段GPU最大3.81/8.18/25.44ms。試験プロセス累積ピークRSS約316MB。GPUメモリ総量・最小Macの保証とは区別する。
- 変更: GradientBackground/GradientBackgroundRenderer/GradientProfileView/SessionColorWell/GradientBackgroundTests/v17.json新規。App/VisualEditor/EffectChain/EffectAutomation/EffectCategory/ImageAnimation/ImageEffects/ImageEffectsEditor/MetalSceneRenderer/PreviewPositionPair/ProjectFile/ProjectMigrator/Scene.metal、関連試験とREADME/関連仕様/AGENTS。
- ビルド: 初回は制限環境のdsymutilで停止（/tmp/my-movie-gradient-build-app.log）。同スクリプトをサービス環境で再実行して成功（/tmp/my-movie-gradient-build-app-final.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strictと同梱Scene.metalの最終ソース一致、git diff --check成功。
- 次: 最新appを再起動し「追加演出 → 背景・図形・マスク → グラデーション背景」で利用。空クリップで隠れる場合は前段の単色背景をOFFにする。
- 既存未コミット変更を保持。実行中処理・未解決の実装障害なし。

# グラデーション背景の設計（完了・未実装）

- 最終更新: 2026-11-21 JST。
- 要件: 2色、変化の偏りカーブ、位置、A→B→A、角度、直線/円形の背景演出を設計する。
- 完了: docs/GRADIENT_BACKGROUND.mdに形状×色の並び、位置/幅/空間カーブの数式、提案初期値、UI、7数値のキー/音楽同期、チェーン合成、保存移行、実装順・受入確認を記録。
- 整理: 空間カーブと時間補間、中心と位置、背景不透明度とクリップ不透明度を分離。円形の往復はリング、中心スポットは色交換で扱う。現行の単色背景と加算光の合成、v17提案と現行v16を区別した。
- 変更: docs/GRADIENT_BACKGROUND.md新規、docs/IMAGE_EFFECTS.mdとAGENTS.mdへ参照追記、PROGRESS.md更新。既存未コミット変更を保持。
- 検証: 現行EffectNode/単色背景描画/保存世代仕様との整合とgit diff --check成功。文書のみのためテスト・app再生成は実施しない。
- 未解決: 実装は未着手。範囲・初期値・偏り1項目カーブは提案値。実行中処理・障害なし。
- 次: 実装依頼時に仕様に沿ってモデル/描画/UI/自動化/保存移行を実装し、検証・整理後にbuild-app.shを実行する。

# ロック解除アイコンのグレー表示（完了）

- 最終更新: 2026-11-20 JST。
- 要件: 解除中の鍵をグレー表示。ロック中は🔐を維持する。
- 確認: 色付き絵文字はforegroundColorだけではグレーにならないため、🔓の画像をグレースケール化して共通ヘッダーで再利用する。
- 完了: 解除中の🔓をグレースケール化して表示。ロック中の🔐はカラーを保持。通常/ドラッグ追従の共通ヘッダーで反映。
- 整理: 解除画像はlazy生成して再利用し、描画ごとの画像変換を避ける。保存モデルの変更なし。
- 検証: 関連3件成功（/tmp/my-movie-lock-gray-tests.log）。実描画の無彩色/カラーとドラッグ/ロック操作を確認。PNG /tmp/my-movie-lock-gray.pngを目視確認。git diff --check成功。
- 変更: TimelineView.swift、VariableLayerTests.swift、docs/VARIABLE_VISUAL_LAYERS.md、AGENTS.md、PROGRESS.md。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-lock-gray-build.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strictとgit diff --check成功。
- 次: 最新appを再起動して利用する。
- 既存未コミット変更を保持。今回の実行中処理・未解決障害なし。

# レイヤーのロックアイコン変更（完了）

- 最終更新: 2026-11-20 JST。
- 要件: ロック中のレイヤーを🔐で表示する。
- 対象: TimelineViewの共通ヘッダー描画と仕様図。通常表示とドラッグ表示は同じ描画を使用する。
- 完了: 共通ヘッダーのロック中表示と仕様図を🔐へ変更。
- 整理・検証: 表示箇所は共通描画1か所で、通常/追従表示に共通反映することを確認。追加の構造変更は不要。文字置換のみのため新規テストは追加せず、git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-lock-icon-build.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strict成功。
- 変更: TimelineView.swift、docs/VARIABLE_VISUAL_LAYERS.md、AGENTS.md、PROGRESS.md。
- 次: 最新appを再起動して利用する。
- 既存未コミット変更を保持。今回の実行中処理・未解決障害なし。

# 電撃ビームの実装（完了）

- 最終更新: 2026-11-20 JST。docs/ELECTRIC_BEAM.mdの実装をユーザー承認。
- 完了: 専用生成ノード、11数値のキー/音楽同期・色/seed変更・XYハンドル、24Hz時計/左トリム、最大6軌道×64区間のmax union→線形加算、後段加工用余白。原文コード/素材は転用しない。
- 保存: v16/読込v13〜16。v15→16で既存ノードを保持し、旧版へのelectricBeam混入を拒否。v12→13変換器を削除、固定v16 fixtureと境界試験を更新。
- 整理: 数値定義をモデルへ集約。専用rendererで一時面1枚と最大50設定のGPU幾何バッファを再利用。移行器の新payload拒否処理を共通化。
- 検証: 全体266件・外部Spine1件スキップ・失敗0（/tmp/my-movie-beam-full.log）。整理後38件成功（/tmp/my-movie-beam-final-tests.log）、専用8件を含む。HDR/alpha保持のCPU参照比較・透明合成/継ぎ目/画面外ぼかし/時計/トリム/UI/履歴/削除/複製/MP4全フレームを確認。
- 画像: /tmp/my-movie-beam-preview.pngを目視確認。手動GUIで実素材を使う操作は未実施。
- 性能: 整理後1080p最大設定1/3/10段GPU最大10.79/22.87/74.46ms。プロセス累積ピークRSS約237MB。最大段数の実時間再生や最小対象Macの保証はしない。GPUメモリ総量とは区別する。
- 変更: ElectricBeam.swift/ElectricBeamGeometry.swift/ElectricBeamRenderer.swift/ElectricBeamTests.swift/v16.json新規、EffectChain/EffectAutomation/EffectCategory/ImageAnimation/ImageEffects/ImageEffectsEditor/MetalSceneRenderer/PreviewPositionPair/ProjectFile/ProjectMigrator/Scene.metal、関連試験とREADME/関連仕様/AGENTS。
- ビルド: 最終./scripts/build-app.sh成功（/tmp/my-movie-beam-build-app.log）。最新dist/MV Studio.app生成済み。codesign --verify --deep --strict、同梱Scene.metalの最終ソース一致、git diff --check成功。
- 次: 最新appを再起動し「追加演出 → 効果線 → 電撃ビーム」で利用する。今回の実行中処理・未解決の実装障害なし。
- 制限環境のMetal不可はmacOSサービス環境で解消。git diff --check成功。既存の炎/Sobel/レイヤー表示変更と別作業の記録を保持。

# 炎アウトラインの実装（完了）

- 最終更新: 2026-11-20 JST。ユーザーがdocs/FIRE_OUTLINE.mdの設計で実装を承認。
- 完了: 専用生成ノード・10数値のキー/音楽同期・XYハンドル・Metal線形加算・時計/左トリム・保存v15/読込v12〜15。原作の見た目を参考にノイズ/パレットを独自実装。原文コード/素材は転用・同梱しない。
- 整理: キー/範囲/初期値/検証をFireOutline.fieldsへ集約し共通評価の参照を辞書化。履歴/素材取得/中間面は既存経路を共有。旧形式拒否のエラーを対象演出名へ改善。
- 変更: FireOutline.swift/FireOutlineTests.swift新規。EffectChain/EffectAutomation/EffectCategory/ImageAnimation/ImageEffects/ImageEffectsEditor/MetalSceneRenderer/PreviewPositionPair/ProjectMigrator/Scene.metal、カテゴリ試験、README/ARCHITECTURE/IMAGE_EFFECTS/EFFECT_CATEGORIES/FIRE_OUTLINE/AGENTS。
- 検証: 全体259件・外部Spine1件スキップ・失敗0（/tmp/my-movie-fire-final-tests.log）。新規8件成功。入力通知・ドラッグ1回確定/取消/初期化、透明中央/矩形外・合成/順序/マスク、時計/トリム、音楽同期/キー、位置ハンドル、複製ID/履歴、保存/移行、MP4全フレーム各5画素を確認。
- 画像: /tmp/my-movie-fire-outline-preview.pngを目視確認。初回の描画試験は既定背景の比較基準、全体試験は数値欄の編集通知を使うよう試験コードを修正し、最終全体実行で解消。
- 性能: 1080p1/3/50段GPU最大11.07/17.78/296.14ms。最大段数での実時間再生、最小対象Macでの性能は非保証。プロセスRSSは他試験も含むためGPUメモリ量とは区別する。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-fire-build-app.log）。最新dist/MV Studio.app生成。codesign --verify --deep --strict、同梱Scene.metalの最終コード一致、git diff --check成功。
- 次: 最新appを再起動し「追加演出 → ぼかし・発光 → 炎アウトライン」から利用する。手動GUIでの実素材操作は未実施。今回の実行中処理・未解決障害なし。既存のレイヤー追従表示等の変更・記録を保持。

# レイヤー並べ替えの半透明表示（完了）

- 最終更新: 2026-11-20 JST。
- 要件: 演出チェーン同様、掴んでいるレイヤーを半透明で追従表示する。
- 確認: EffectChainListは元行30%・追従行85%。TimelineViewは現在仮順序と挿入線だけ。
- 方針: 押下時の可視レイヤー群（ヘッダー/クリップ/展開レーン）を取り込み、掴み位置を保って85%で追従。仮順序内の元行は30%へ薄め、挿入線は最前面。既存の確定/取消/保存を維持する。
- 完了: 元行30%・追従85%と枠/影、前面の挿入線。掴み位置/展開レーン/画面内クリップ、取消/確定を保持。再生ヘッドを追従画像から除外。
- 整理: 取得・表示座標・描画をヘルパーへ分離、表示画像は押下時1回だけ作成。保存モデルは変更なし。
- 検証: 関連21件成功（/tmp/my-movie-layer-drag-tests-final.log）。実描画の元行減光/追従の半透明、閾値、追従位置、取消/1回確定、時刻維持を検証。PNG /tmp/my-movie-layer-drag-floating.pngを目視確認。git diff --check成功。
- 変更: TimelineView.swift、VariableLayerTests.swift、docs/VARIABLE_VISUAL_LAYERS.md、AGENTS.md、PROGRESS.md。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-layer-drag-build.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strictとgit diff --check成功。
- 次: 最新appを再起動し、レイヤーヘッダーの≡を上下ドラッグして利用する。
- 既存未コミット変更を保持。今回の実行中処理・未解決障害なし。

# Sobel＋色収差の実装（完了）

- 最終更新: 2026-11-20 JST。docs/SOBEL_CHROMATIC.mdの設計で実装をユーザー承認。
- 完了: 専用ノード・4モードUI・5数値のキー/音楽同期・Metal加工・時計/トリム・保存v15/読込v12〜15。v11変換器削除、固定v15 fixtureと境界試験を更新。原文コード/映像は転用せず独自実装。
- 整理: 時計/モード/近傍評価をモデル、GPU加工を専用rendererに分離。範囲/既定値をモデルと共通数値定義で共有し、中央サンプルを再利用。中間面の余白を偶数pxへ揃え図形の微分AAを安定化。
- 変更: SobelChromatic.swift/SobelChromaticRenderer.swift/SobelChromaticTests.swift新規、EffectChain/ImageEffects/ImageAnimation/EffectAutomation/EffectCategory/ImageEffectsEditor/MetalSceneRenderer/Scene.metal/ProjectFile/ProjectMigrator、保存fixture/移行・カテゴリ・チェーン試験、設計/README/関連保存仕様/AGENTS。
- 検証: 全体250件成功・外部Spine1件スキップ（/tmp/my-movie-sobel-full.log）。GPU対CPU/透明・半透明・HDR・加算光/4モード/時計・トリム/コピー・履歴・音楽同期/UI/順序・キャッシュ/MP4全12フレーム各5画素の一致を確認。git diff --check成功。PNG /tmp/my-movie-sobel-preview.pngを目視確認。
- 計測: 単独試験1080p1/3/8段GPU最大7.08/13.56/32.06ms、プロセス最大RSS43.9/44.3/45.5MB。GPUメモリ総量・最小対象Mac・50段の保証値ではない。
- 最終検証: 整理後の関連33件成功（/tmp/my-movie-sobel-final-tests.log）。./scripts/build-app.sh成功（/tmp/my-movie-sobel-build-app.log）、最新dist/MV Studio.app生成済み。codesign --verify --deep --strictと同梱Scene.metalの原文一致、git diff --check成功。
- 次: 最新appを再起動し、「追加演出 → 色・質感 → Sobel＋色収差」から利用する。手動GUI操作・実素材での初期値調整は未実施。今回の実行中処理・未解決障害なし。既存変更・別作業の記録を保持。
- 環境: 制限環境ではMetal/NSFileCoordinatorが失敗するため、検証とapp生成はmacOSサービスにアクセス可能な実行を使用。

# 電撃ビームの設計（提案作成済み）

- 最終更新: 2026-11-19 JST。要件: Shadertoy wsjGRwを組み込む設計。実装は対象外。
- 確認: ブラウザーでAnime background / mmerchanteのImageコードを読取。電撃6層・各22区間、背景とノイズのテクスチャ、iFrame/iTime混在を確認。
- 完了: docs/ELECTRIC_BEAM.mdに独立生成ノード、UI初期値、24Hz時計、GPU区間描画、alpha保持、余白、自動化、保存移行、実装順と受入条件を記録。AGENTSへ参照追記。
- 整理: 背景・固定導入を分離。継ぎ目のmax union、有限半径の光、余白への生成、既存ノードID/時計/XY操作の共用を明記。
- 検証: 現行チェーン・カテゴリ・保存v14・位置ハンドルと照合。git diff --check成功。文書のみでテスト・app再生成は対象外。
- 未完了: 実装、原作コード利用条件、実画面の初期値調整、GPU計測。値と再現方法は提案。
- 次: 意見を反映。実装依頼時は保存版と可変レイヤー作業を再確認し、利用条件・モデル・CPU幾何から着手。実行中処理なし。並行更新された別作業の進捗と既存変更を保持。

# 炎アウトラインの組込設計（完了・実装未着手）

- 最終更新: 2026-11-19 JST。要件: Shadertoy 3lfGR7を追加演出へ組み込む設計。実装は対象外。
- 確認: ブラウザーでDogrtt「Inner outline test」のImageコードを確認。素材輪郭抽出ではなく四辺の内向き炎。参照元の不透明黒背景を透明加算へ置き換える提案。
- 完了: docs/FIRE_OUTLINE.mdに矩形/10数値・自動化・時計/トリム・Metal生成・alpha0 RGB・チェーン/マスク・保存・変更箇所・受入条件を記載。AGENTSへ参照を追記。
- 整理: 生成と輪郭抽出の範囲を明確化。既存のノード/共通評価/生成面を再利用し、色空間・反転・最終不透明度の責務を統一。提案と確認済み事実を区別。
- 検証: 参照ソースと既存チェーン/カテゴリ/保存v14のコードを照合。文書差分と参照先を確認。コード変更なし、ビルド/描画試験は対象外。
- 変更ファイル: docs/FIRE_OUTLINE.md、AGENTS.md、PROGRESS.mdのみ。他の進行中変更は保持。
- 未解決: コード転用条件/クレジット、初期値の視覚調整、性能は実装時に確認。設計の障害なし。実行中処理なし。
- 次: 実装指示後、利用条件を確認し、モデル→自動化→Metal→UI→試験→整理→最終appビルドの順に進める。

# Sobelフィルター＋色収差の設計（提案作成済み）

- 最終更新: 2026-11-19 JST。要件: Shadertoy Nl33D2の演出を組み込む設計。実装は対象外。
- 参照: ブラウザーでNeon6/JzscwhatのImageコードを確認。時間で輪郭と色収差が切り替わる。負数pow・赤成分alphaは安全な式へ再定義する設計。
- 完了: docs/SOBEL_CHROMATIC.mdに専用チェーンノード、4モード、数値/色、GPU処理、透明/加算光、余白、時計、自動化、保存移行、実装順、受入条件を記録。AGENTSへ参照を追記。
- 整理: 既存色収差との責務、同じ入力を読む2処理のsupport最大値、余白に依存しない画面座標、元作品との差異を明記。現行v14の進行中変更を確認し、次版での移行を設計。
- 検証: 文書と実コードのチェーン/中間面/自動化/保存境界を照合。今回の文書差分のgit diff --check成功。全体検証は既存のVisualEditor.swift:168の末尾空白で失敗（今回変更せず）。文書のみのためテスト・app再生成は対象外。
- 未完了: 実装、元コード転用時のライセンス確認、実素材の初期値調整、GPU性能計測。提案値は未確定。
- 次: 設計への意見を反映。実装依頼時に保存バージョンと可変レイヤー作業の状態を再確認し、モデル・参照計算から着手する。今回の実行中処理なし。既存の未コミット変更と別作業の進捗を保持。

# 可変タイムラインレイヤーの実装（完了）

- 最終更新: 2026-11-19 JST。docs/VARIABLE_VISUAL_LAYERS.mdの実装をユーザー承認。
- 完了: 初期3段/最大50段・最低1段、追加/削除/改名/上下移動/ヘッダードラッグ、表示/ロックを実装。UUIDへ所属/選択/高さ/開閉を統一し、順序は配列だけが所有する。
- 保存: v14/対応v11〜14。v13→14で既存ID・3空段・順序を保持し行高をUUIDキーへ変換。固定fixture v14を追加、範囲外のv10変換器を削除。
- 描画: 非表示段の取得/出力検証を省略。order/隣接maskOwnerIDで空・非表示段を飛び越さない。対象名は仮順序でも更新。素材再利用と取得世代を保持、非表示/削除のSpineキャッシュを解放。
- 整理: 段の値操作/ロック/素材変更の判定をVisualLayerEditingへ集約。共通行記述から段座標/境界/スクロールを計算し、フレームの段情報更新を共通化。終了時のドラッグ/名前欄取消も追加。
- 検証: 全体241件、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-layers-full.log）。整理後関連52件成功（/tmp/my-movie-layers-final-related.log）。最終40件は外部サンプル1件スキップ・失敗0（/tmp/my-movie-layers-final.log）。追加の最終4件も成功（/tmp/my-movie-layers-last.log）。新規8件で6段混在・ロック/素材管理・保存/履歴/行高・非表示欠損・MP4全6フレームを確認。
- 性能: 1080p全画面10/20/50段、GPU p95約7.57/32.20/105.95ms、試験プロセス累積ピークRSS約340/501/901MiB。20段+3放射ブラー約41.48ms。最大50段を編集/保存上限とし、30fpsは保証しない。最小対象Macは未計測。
- 目視: /tmp/my-movie-variable-layers.pngで6段/名前/選択/表示切替の描画を確認。実素材を使う手動GUI操作は未実施。
- 変更: VisualLayerEditing.swift/VariableLayerTests.swift/v14.json新規、VisualTrack/各編集UI/TimelineHeights/各フレーム取得/MetalSceneRenderer/ProjectFile/ProjectMigrator/関連テスト、README/関連仕様/AGENTS/PROGRESS。
- ビルド: 最終./scripts/build-app.sh成功（/tmp/my-movie-layers-build-app-final.log）。最新dist/MV Studio.appを生成。codesign --verify --deep --strict、git diff --check成功。
- 次: 最新appを再起動し、タイムライン左上「＋レイヤー」と各段ヘッダーで利用する。今回の実行中処理・未解決障害なし。
- 制限環境のMetal不可はmacOSサービス環境で解消。未解決の実装障害なし。既存未コミット変更を保持。

# パーティクル画像の実装（完了）

- 最終更新: 2026-11-19 JST。docs/PARTICLE_IMAGES.mdの実装をユーザー承認。
- 要件: 4粒子演出の画像指定・回転/大きさ/色/合成・自動化、素材管理・保存・共通描画。未指定時は既存形状。
- 現在: 共通ParticleAppearanceをノードに追加、16数値を自動化へ接続。4種の画像GPU描画・選択/読込/ドロップ/解除UI・素材使用/削除/置換・コピー・プレビュー/出力の画像取得を実装。
- 保存: v13/対応v10〜13。v12→13で固定の標準外観を付与。画像未指定は標準へ正規化、ファイル欠損は参照を保持。
- 整理: 粒子データ生成をParticleImageInstancesへ分離。画像用テクスチャ共有/専用2048px表現/出力時128MiB予算内固定、サムネイル同期を共通化。
- 完了: ./scripts/build-app.sh成功（/tmp/my-movie-particle-build-app.log）、最新dist/MV Studio.app生成済み。codesign --verify --deep --strict、git diff --check成功。
- 変更: ParticleAppearance.swift/ParticleAppearanceEditor.swift/ParticleImageInstances.swift新規、EffectChain/EffectAutomation/ImageAnimation/ImageEffects/MetalSceneRenderer/Scene.metal/VisualRenderLayer/VisualFrameProvider/PreviewFrameReuse/VisualTrack/VisualAssetLoader/VisualEditor/VisualAssetManager/ClipClipboard/PlacementEditor/ProjectFile/ProjectMigrator、ParticleImageTestsと関連テスト/fixture、README/関連仕様/AGENTS。
- 次: 最新appを再起動し、4種の粒子演出の「粒子の見た目」で画像を選択する。実行中処理・未解決障害なし。手動GUIの実素材操作は未実施。既存未コミット変更を保持。
- 検証: 整理前の関連28件成功（/tmp/my-movie-particle-integration.log）。4演出/元形状/上下/半透明/履歴/素材依存/欠損/出力固定/UI読込/別プロジェクトコピー/MP4比較/旧形式を確認。1080p3段×4発生源×200粒GPU最大12.75ms。最小対象Macの保証・ピークメモリ計測は未実施。
- 最終検証: 全体234件・外部Spine1件スキップ・失敗0（/tmp/my-movie-particle-full.log）。整理後の関連35件も成功（/tmp/my-movie-particle-final.log）、欠損時キャッシュ・画像矩形比・回転位相・v12→13固定既定値も確認。最終性能はGPU最大14.23ms（同ログ）。git diff --check成功。
- 環境: 制限環境のMetal不可、macOSサービスへアクセス可能な実行で成功。debug/releaseビルド成功。

# 演出チェーンのドラッグ表示（完了）

- 最終更新: 2026-11-19 09:14 JST。ユーザーがdocs/EFFECT_CHAIN_DRAG.mdの仕様で実装を承認。
- 実装: EffectChainListで5ptの待機/実ドラッグ、元行30%/追従行85%の共通描画、枠/影、前面の黄色挿入線、閉じた手/操作不可カーソルを実装。描画はvisibleRectへクリップし、領域外では最後の仮順序を保持、最終mouseUp座標で確定。
- 整理: 行描画と移動先計算・終了処理を共通化。長い名前は末尾省略。モデル更新/編集不可/ビュー取外しで取消し、待機クリックではプレビュー通知を出さない。ドラッグ中は右クリックメニューを開かない。
- 検証: 新規4件とチェーン/カテゴリ/配置の関連19件成功（/tmp/my-movie-chain-drag-test2.log）。ライト/ダークの実描画で不透明度と取消後の復元を確認し、PNGも目視確認（/tmp/my-movie-chain-drag-light.png、dark.png）。初回はテストfixtureのactor指定漏れを修正。
- 最終検証: 新規5件を含む関連23件が成功（/tmp/my-movie-chain-drag-final.log）。スクロール部分表示/領域外/メニュー抑制/待機取消と既存の履歴・配置・MP4も確認。git diff --check成功。README/docs/EFFECT_CHAIN/docs/EFFECT_CHAIN_DRAG/AGENTSを実装内容へ更新。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-chain-drag-build.log）。最新dist/MV Studio.app生成済み。codesign --verify --deep --strictとgit diff --check成功。
- 次: 最新appを再起動し、演出ハンドルをドラッグして使用する。実マウスによる手動GUI操作は未実施。実AppKitイベント・描画・関連回帰は自動試験で確認。今回の実行中処理・未解決障害なし。既存のカテゴリ等の未コミット変更を保持。

# 演出チェーンのドラッグ表示（提案作成済み）

- 最終更新: 2026-11-19 JST。要件: ドラッグ中の項目を薄く表示し、移動対象を見分けやすくする仕様の検討。実装依頼ではない。
- 確認: EffectChainListは元行を通常表示したまま黄色の挿入線だけを描画し、押下直後からdrag状態を持つ。
- 完了: docs/EFFECT_CHAIN_DRAG.mdに元行30%/追従行85%/5pt開始閾値/ポインター追従/領域外/取消/履歴/受入条件を提案として記録。docs/EFFECT_CHAIN.mdとAGENTS.mdから参照。
- 整理・検証: 表示透明度と演出値、選択とドラッグ対象、待機と確定を区別。現行の仮プレビュー/1回確定/取消処理と照合し、git diff --check成功。文書のみのためテスト・アプリ再生成は対象外。
- 次: ユーザーの意見を受けて仕様を確定する。実装未着手、今回の実行中処理なし。既存の未コミット変更を保持。

# 演出カテゴリの実装（完了）

- 最終更新: 2026-11-19 JST。ユーザーがdocs/EFFECT_CATEGORIES.mdの仕様で実装を承認。
- 要件: 25種類を6カテゴリに分類、末尾/途中追加で共用、追加済み/無効状態を表示、チェーン順維持。
- 確認: 演出チェーン実装済み（v12）。仕様のチェーン導入後ルールを適用し、直下段マスクは固定出力設定として分類から除外する。
- 完了: EffectCategoryに25種類/6カテゴリとメニュー生成を集約。末尾/途中追加の再検証と詳細表示、追加済み/無効表示を実装。
- 整理: 未表示の旧選択欄と専用処理を削除しチェーン選択へ統一。既存演出UIテストを階層メニュー探索へ更新。
- 検証: 新規3件＋レイアウト/履歴関連3件成功（/tmp/my-movie-categories-test.log）。演出UI/Undo/自動保存/レイアウト関連24件成功（/tmp/my-movie-categories-related.log）。旧メニュー参照を前提にした試験は現在の表示メニューを確認する方式へ更新。
- ビルド: 制限環境のdsymutilがOperation not permittedで失敗（/tmp/my-movie-categories-build.log）。通常権限の./scripts/build-app.sh成功（/tmp/my-movie-categories-build-access.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strict成功。
- 最終検証: git diff --check成功。手動でのメニュー/VoiceOver操作は未実施。ネイティブNSMenuを使い、関連UI/モデル/履歴は自動試験で確認。
- 次: 最新appを再起動し、追加メニューまたはチェーン行の「この後に追加」からカテゴリを選ぶ。今回の実行中処理・未解決障害なし。
- 既存未コミット変更と別作業の進捗を保持。変更: EffectCategory.swift/EffectCategoryTests.swift新規、ImageEffectsEditor/EffectChainList、既存演出UI試験、README/docs/EFFECT_CATEGORIES/AGENTS/PROGRESS。

# 可変タイムラインレイヤーの具体設計（提案作成済み）

- 最終更新: 2026-11-19 JST。
- 要件: 必要に応じてタイムラインのレイヤーを増やせる方式の設計。方式はユーザー指定、詳細は提案、実装は対象外。
- 調査: VisualTrack/VisualEditor/TimelineView/TimelineHeights/VisualFrameProvider/PreviewFrameReuse/MetalSceneRenderer/EditHistoryと既存検討資料を確認。
- 方針: 安定IDと背面→前面の配列順を分離。操作・非表示/ロック・隣接マスク・非同期取得・保存移行を一体で定義する。
- 完了: docs/VARIABLE_VISUAL_LAYERS.mdに操作・モデル・マスク・ロック・性能・履歴・移行・実装単位・受入条件を記録。比較資料とAGENTSの参照を更新。
- 整理・検証: ID/順序の責務、入力・ロックの共通判定、空段を保持するマスク、非同期処理の再検証を整理。git diff --check成功。文書のみでapp再生成不要。
- 次: 詳細案への意見を反映し、実装依頼後に現行保存形式と性能上限を再確認して着手する。コード未変更。
- 既存未コミット変更を保持。今回の実行中処理・障害なし。

# 多数画像のレイヤー方式の検討（提案作成済み）

- 最終更新: 2026-11-19 JST。
- 要件: クリップ内サブレイヤーとタイムラインのレイヤー追加を比較。今回は設計のみ。
- 確認: VisualTrackの固定3段検証、TimelineViewの固定行、TimelineHeightsのslot依存、演出チェーン・直下段マスク。
- 方針: 可変レイヤーを先行し、まとめ編集は後段で検討。既存未コミット変更・別作業の記録を保持。
- 完了: docs/VISUAL_LAYER_SCALING.mdへ比較・推奨仕様・移行・マスク・性能・受入条件を記録。AGENTS.mdに参照追記。
- 整理・検証: 表示整理と合成グループを区別し、安定ID・マスク隣接規則・保存境界を確認。文書のみでコード変更・アプリ再生成はなし。
- 次: ユーザーの意見を受けて仕様を確定する。実装未着手。
- 今回の実行中処理なし。他作業のビルド状態は未確認。

# 演出チェーンの実装（完了）

- 最終更新: 2026-11-19 08:59 JST。ユーザーがdocs/EFFECT_CHAIN.mdで実装を承認。
- 完了: 順序付きノードが設定・安定ID・キー・同期・範囲を所有。UIは縦一覧/上下ドラッグ/挿入線/上下移動・途中追加・削除メニュー/有効切替/全体バイパス。自クリップと直下段のマスクを分離し同時使用可能。
- 描画: 素材取得・基本変形→生成/加工ノードの直列評価→最終不透明度→段間マスク/合成。後段加工は前段粒子・発光も対象。alpha0の加算光を色補正/2値化/高輝度抽出で保持。余白付き2面と発光scratchを再利用し、静的チェーンをキャッシュする。
- 保存: v12、対応v9〜12。v11→12で決定的ID/固定順からのチェーン生成・自動化移動・mask分離。読込時に外観変更を説明し原本バックアップを共有。コピーはノード/キーIDを更新、トリムで時計を保持。ノードID＋パラメーターで演出レーン高を保存。
- 整理: 固定順レンダラー・未使用scratch・旧zoomLoopImage・mask.target/対象切替UIを削除。種類別設定はノードへの投影API、基本変形と演出の自動化操作は既存共通APIへ集約。README/関連設計/AGENTSを更新。
- 検証: 全218件、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-chain-full2.log）。最終表示調整後の関連20件も成功（/tmp/my-movie-chain-final.log）。新規10件で順序差、全種類の後段加工、光の保持、マスク、移行、ドラッグ取消、Undo/バイパス、ノード高さ、MP4の実フレーム一致を確認。
- 性能: 3段の放射光線1800フレームでGPU p95 24.18ms、最大28.41ms。3段マスク/粒子でGPU最大13.60ms（同ログ）。最小対象Macや全演出最大値併用時の負荷保証・ピークメモリ計測は未実施。
- 目視: /tmp/my-movie-mask-inspector.pngでチェーン一覧とマスク詳細を確認。暗色時の行メニュー色を調整。実素材を用いた手動GUI操作は未実施。
- ビルド: ./scripts/build-app.sh成功。最終表示調整後の最新dist/MV Studio.appを生成済み（/tmp/my-movie-chain-build-final.log）。codesign --verify --deep --strictとgit diff --check成功。
- 次: 最新appを再起動し、「追加演出」の一覧で順序を調整する。実行中処理・未解決障害なし。既存未コミット作業を保持。

# 演出カテゴリの仕様検討（提案作成済み）

- 最終更新: 2026-11-19 JST。要件: 長くなった演出項目をカテゴリごとに選択しやすくする仕様を検討する。今回は設計のみ。
- 調査: ImageEffectsEditorの25種類・追加メニュー・追加済み選択、docs/EFFECT_CHAIN.mdの提案を確認。
- 方針: 追加メニューを1段のカテゴリへ分類し、追加済み選択は直接アクセスを維持。分類と描画順を分離する。
- 完了: docs/EFFECT_CATEGORIES.mdへ25種類/6カテゴリ、追加済み選択、重複防止、チェーンとの関係、状態保持と受入条件を記録。AGENTS.mdへ参照追記。
- 整理・検証: 全25種類の所属を照合、分類と適用順を分離、入れ子メニューの状態更新の注意点を記録。文書のみでテスト・app再生成は対象外。git diff --check成功。
- 次: ユーザーの意見を受けて仕様を確定する。未実装。既存の未コミット変更と別作業の進捗を保持。
- 今回の実行中処理・障害なし。

# 2値化演出の実装（完了）

- 最終更新: 2026-11-19 JST。ユーザーがdocs/BINARIZATION.mdの仕様で実装を承認。
- 要件: 2色・しきい値・適用率、透明度保持、色交換、キー/音楽同期、保存/Undo、プレビュー/出力を共通経路で実装。
- 現在: モデル・UI・共通GPU処理・キャッシュ/放射ブラー経路を実装済み。既存未コミット変更を保持。
- 検証: 制限環境はMetal取得/Core Image描画不可。macOSサービスへアクセス可能な環境でUI・保存/自動化・合成は成功。しきい値等号の原色判定でsRGB変換の浮動小数点誤差を検出し、端点の厳密保持を追加。MP4試験も追加。
- 完了: 関連5件成功（/tmp/my-movie-binarization-test-final.log）。原色等号/0/100%・半透明/透明・色交換/混合・自動化/音楽同期・キャッシュ・放射ブラー・MP4を確認。
- 整理: フィルター要否を共通判定へ集約し、数値範囲/初期値は既存Effect定義からUIへ供給。削除/Undo/プロジェクト保存の結合試験を追加。
- 検証: 最終全体208件、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-binarization-full.log）。新規6件は削除/Undo/保存復元を含め成功。
- 変更: BinarizationRenderer.swift/BinarizationTests.swift新規、ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer、README/docs/BINARIZATION/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。
- ビルド: 権限のある環境の `./scripts/build-app.sh` 成功（/tmp/my-movie-binarization-build-access.log）。最新dist/MV Studio.app生成、codesign --verify --deep --strictとgit diff --check成功。
- 次: 最新appを再起動し、画像・演出→追加演出→2値化を追加する。実素材の手動GUI操作は未実施。
- 環境: 制限環境はdsymutilのOperation not permittedで失敗（/tmp/my-movie-binarization-build.log）。権限のある環境の再実行で解消。
- 実行中処理・未解決障害なし。既存のXYハンドル/プロジェクト移行と他仕様検討の変更を保持。

# 演出チェーンの仕様検討（提案作成済み）

- 最終更新: 2026-11-19 JST。要件: 演出を適用する順番を制御する仕様を考える。実装は依頼されていない。
- 完了: docs/EFFECT_CHAIN.mdへ直列評価・UI・作用範囲・マスク分離・ノード単位自動化・保存移行・GPU制約・受入条件を記録。AGENTS.mdへ参照追記。
- 調査: MetalSceneRenderer.process/drawClip/段合成、ImageEffectsEditor、既存演出・2値化仕様案を照合。
- 整理: 素材加工と生成を統一、ブルーム/グレアは順次入力、シェイクと自クリップマスクは前段全体へ適用。基本変形・最終不透明度・直下段マスクは固定工程。加算光のalpha=0と後段加工の契約を実装時の必須事項に明記。
- 検証: 文書の整合性とgit diff --checkを確認。文書のみのためテスト・アプリ再生成は対象外。既存の未コミット実装を保持。
- 次: ユーザーの意見を受けて仕様を確定する。実装未着手、実行中処理なし。

# 2値化演出の仕様検討（提案作成済み）

- 最終更新: 2026-11-19 JST。
- 要件: 追加演出「2値化」の仕様を検討する。実装は依頼されていない。
- 現在: 既存の追加演出、共通オートメーション、MetalSceneRendererの素材加工と合成経路を確認済み。
- 方針: 2色の輝度しきい値処理、透明度保持、しきい値/適用率の自動化を提案する。
- 完了: docs/BINARIZATION.mdへ対象・設定・色空間・透明度・処理順・自動化・保存・受入条件を記録。AGENTS.mdへ参照を追記。
- 整理・検証: 厳密な2色と適用率/後段効果の関係、しきい値端点、移行作業との独立性を整理。文書のみのためテスト・アプリ再生成は対象外。
- 次: ユーザーの意見を受けて仕様を確定する。実装は未着手。
- 既存のプロジェクト移行等の未コミット作業を保持。今回の実行中処理なし。

# プロジェクト形式の3世代移行（完了）

- 最終更新: 2026-11-19 JST。docs/PROJECT_MIGRATION.mdの実装依頼。
- 要件・実装: v11保存・v8〜11段階読込。固定既定値、未知項目/範囲外番号の拒否、元Dataのバックアップ、外部更新検出、atomic保存。音声/曲長検証と移行保存後に編集状態を切り替える。
- 整理: ProjectStorageを専用ファイルへ分離。ProjectMigratorへ旧構造変換/既定値/未知項目検査を集約。Appの重複モデル引数とupgradeVersionを除去。
- 変更: ProjectMigrator.swift/ProjectStorage.swift新規、ProjectFile.swift/App.swift/Package.swift/ShapeTests.swift、ProjectMigrationTests.swiftとv8〜11固定fixture新規、README・関連設計書・AGENTS・PROGRESS。
- 検証: 全体202件、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-migration-full.log）。最終移行8件成功（/tmp/my-movie-migration-final.log）。起動/明示読込、失敗時の元ファイル・旧編集状態保持、バックアップ一致、保存順序、評価値、既定値を確認。git diff --check成功。
- 環境: 制限環境ではNSFileCoordinatorがCocoa 512で失敗。macOSサービスへアクセスできる環境で成功。
- 制約: 保存契約を特定できない開発途中の同一v10のwidth/height型放射光線は理由を示して拒否。fixtureは型履歴に基づく合成データで、ユーザー実ファイルの手動移行は未検証。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-migration-build.log）。最新dist/MV Studio.appを生成。codesign --verify --deep --strictとgit diff --check成功。
- 次: 最新appを再起動して利用する。今回の実行中処理・未解決障害なし。既存・他作業の未コミット変更は保持。

# プロジェクト形式の3世代移行の検討（提案作成済み）

- 最終更新: 2026-11-19 JST。
- 要件: バージョン番号を持ち、3世代前まで変換して読み込む仕様の検討。今回は設計のみ。
- 調査: ProjectFileはcurrentVersion=10で一致のみ受入。ProjectStorageはdecode後にvalidate、Appは音声解析・区間検証後に自動保存する。v10内にも保存構造の変更があるため、番号だけで過去構造を特定できない。
- 完了: docs/PROJECT_MIGRATION.mdに現行＋過去3世代、隣接変換、v10内構造差、バックアップと自動保存、失敗時処理、受入条件を提案として記録。AGENTS.mdへ参照追記。
- 整理・検証: 現行実装の読込/検証/保存順序と照合し、提案と現仕様を区別。文書のみでテスト・app再生成は対象外。git diff --checkで確認。
- 次: 仕様採用後、Git履歴と旧JSONを照合しv8/v9/v10の変換可能性を確認する。実装・移行実証は未実施。
- 既存のXYプレビューハンドル実装中の変更を保持。今回の実行中処理なし。

# XYプレビューハンドルの実装（完了）

- 最終更新: 2026-11-19 JST。ユーザーがdocs/PREVIEW_HANDLES.mdの仕様で実装を承認。
- 要件: 座標欄クリックで1組のハンドル、XYドラッグ/Shift軸制限/取消/Undo1回、各座標系・自動化・歌詞・スペクトラムへ対応。
- 現在: 共通オーバーレイ・13組の座標ペア、各編集器の仮編集/確定、表示とキー操作を実装済み。整理と回帰検証中。
- 検証: 新規5件成功（/tmp/my-movie-handles-test.log）。追加の欄/ラベル/フォーカス/ESC操作を検証する。初回はキャッシュ権限エラー、/tmpへモジュールキャッシュ指定で解消。
- 整理: 座標変換/ペア/評価後位置を共通型へ集約、ハンドル外はヒットテストを通過、基準位置の小数保持、履歴とキャンセルの責務を整理。
- 検証: 関連16件成功（/tmp/my-movie-handles-related.log）。AppKit画像 /tmp/my-movie-preview-handle.png を目視確認。全体試験は制限環境のメディア/Core Imageアクセスで多数失敗しており、アクセス可能な環境で再検証する。
- 検証: アクセス可能な環境の全194件は外部Spineサンプル1件スキップ、失敗0（/tmp/my-movie-handles-full-access.log）。最終整理後の関連16件も成功（/tmp/my-movie-handles-final.log）。余白補正・入力/ハンドルのEsc順序・Undo1回・数値の小数保持も確認。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-handles-build.log）。最新dist/MV Studio.app生成済み。codesign --verify --deep --strictとgit diff --check成功。
- 変更: PreviewHandle.swift/PreviewPositionPair.swift/PreviewHandleTests.swift新規、App/StudioWindow/PreviewView/各数値編集器、README/docs/PREVIEW_HANDLES/AGENTS/PROGRESS。既存docs/PROJECT_MIGRATION.mdは変更しない。
- 次: 最新appを再起動し、位置X/Yをクリックしてプレビューのハンドルを操作する。実素材での手動GUI操作は未実施。AppKitイベント/描画・モデル・履歴・全体出力回帰は自動試験で確認。
- 実行中処理・障害なし。

# XYプレビューハンドルの仕様検討（提案作成済み）

- 最終更新: 2026-11-19 JST。
- 要件: 画像や演出の位置X/Yをプレビュー上のハンドルで操作する。該当数値欄のクリックを表示契機とする案を検討する。
- 現在: PreviewView、DragValueField、ImageParameter、描画座標を確認。設計のみでコード実装は行わない。
- 方針: 座標ペアを明示登録し、対象を1組保持。既存の基準値編集と共通化する。
- 完了: docs/PREVIEW_HANDLES.mdへ提案を記録。表示解除・自動化・履歴・異なる座標系を整理。AGENTS.mdへ参照追記。
- 検証: 設計を既存数値操作/描画と照合。文書のみのためビルド不要。git diff --checkで空白検証。
- 次: ユーザーの意見を受けて仕様を確定し、その後に実装する。コードは未変更。
- 実行中処理・障害なし。

# 放射光線の回転方向のばらつき（完了）

- 最終更新: 2026-11-19 JST。要件: 光線の向きが回転するようなばらつきを発生させる。
- 方針: 形状のばらつきで、コマごとの全体回転（最大±180°）と既存の線ごとの角度変動を制御。更新頻度で切替、0%では回転なし、頻度0では静止。固定seed/シーク/トリムを維持。
- 実装・整理: 共通形状生成に全体回転を追加。専用乱数の評価はループ外で1回、既存の線別乱数・楕円変換・中心光・時計を共有し、保存項目は増やさない。UI/README/設計/AGENTSを更新。
- 検証: 関連7件成功（/tmp/my-movie-rays-rotation-test.log）。20コマの45°超の向き変化、共通回転、コマ内固定、0%/頻度0、再現性、トリム、保存/UI/Metal/MP4を確認。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-rays-rotation-build.log）。最新dist/MV Studio.app生成、署名検証成功。
- 変更: RadialRays.swift、ImageEffectsEditor.swift、RadialRaysTests.swift、docs/RADIAL_RAYS.md、README.md、AGENTS.md、PROGRESS.md。生成PNGで形状を確認。
- 次: 最新appを再起動し、形状のばらつきと更新頻度で回転方向の変化を調整する。実行中処理なし。
- 既存未コミット変更を保持。未解決障害なし。

# 放射光線の最大長を2倍（完了）

- 最終更新: 2026-11-19 JST。要件: 中心からの長さの最大を表示768/実寸7680pxへ拡大。
- 方針: 共通パラメーター定義の上限を更新し、UI/検証/自動化に反映。初期値・10px単位・中心正円は維持。
- 実装・整理: 上限はEffectAutomationの一箇所で定義し、既存のUI倍率変換・モデル検証・自動化範囲へ共通反映。関連文書の上限も更新。
- 検証: 関連7件成功（/tmp/my-movie-rays-max-test.log）。7680px入力/超過制限/保存/自動化/MP4を確認。最大長・128本・3段・にじみ100px・1800フレームのGPU p95約30.08ms、最大約37.15ms（環境依存）。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-rays-max-build.log）。最新dist/MV Studio.app生成、署名検証とgit diff --check成功。
- 変更: EffectAutomation.swift、RadialRaysTests.swift、docs/RADIAL_RAYS.md、AGENTS.md、PROGRESS.md。
- 次: 最新appを再起動し、最大768（7680px）まで利用する。実行中処理なし。
- 既存未コミット変更を保持。未解決障害なし。

# 放射光線の長さ操作単位（完了）

- 最終更新: 2026-11-19 JST。要件: 中心からの長さを表示1/10、ドラッグの実寸変化10倍へ変更。
- 方針: 既存ImageEffectsEditor.numericの10倍変換へraysLengthを追加。保存/キー/同期/描画のpx値は保持する。
- 実装・整理: 既存numericの倍率指定を対象項目リストへ整理し、raysLengthも同じ読書き・初期値・範囲・単位表示の変換を再利用。表示144=1440px、3目盛り=30px。
- 検証: 関連14件成功（/tmp/my-movie-rays-length-test.log）。表示144/入力200→2000px、3目盛り→30px、取消・初期化・共通項目・描画/MP4を確認。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-rays-length-build.log）。最新dist/MV Studio.app生成、署名検証成功。
- 変更: ImageEffectsEditor.swift、RadialRaysTests.swift、docs/RADIAL_RAYS.md、AGENTS.md、PROGRESS.md。
- 次: 最新appを再起動し、10px単位の長さ操作を利用する。実行中処理なし。
- 既存未コミット変更を保持。未解決障害なし。

# 放射光線の中心円を正円に固定（完了）

- 最終更新: 2026-11-19 JST。要件: 中心円を常に正円にする。
- 方針: 光線だけに潰れ具合を適用し、中心光と光輪はcoreSize由来の等しいXY半径を使用する。
- 完了・整理: 中心光のXY半径をcoreSize/2に統一。光線用axisScaleは光線の半径だけに使用し、中心光の形状計算から分離。仕様書/README/AGENTSを更新。
- 検証: 関連6件成功（/tmp/my-movie-rays-circle-test.log）。潰れ具合−99/−50/0/50/99%で中心光のXY半径60pxと画素不変を確認。光線の楕円形、UI/保存/履歴/MP4も成功。60秒負荷試験は再実行せず。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-rays-circle-build.log）。最新dist/MV Studio.app生成、署名検証とgit diff --check成功。
- 変更: RadialRays.swift、RadialRaysTests.swift、docs/RADIAL_RAYS.md、README.md、AGENTS.md、PROGRESS.md。生成PNGで中心が正円であることを目視確認。
- 次: 最新appを再起動して利用する。実行中処理なし。
- 既存未コミット変更を保持。未解決障害なし。

# 放射光線の長さ・潰れ具合（完了）

- 最終更新: 2026-11-19 JST。要件: 広がりの幅/高さを、中心からの長さと正円からの潰れ具合へ置換。
- 方針: lengthは長半径1〜3840px、squashは-99〜99%、0で正円、正で横長、負で縦長。初期1440px/43.75%で現状の初期形状を維持。互換処理は残さない。
- 完了: モデル/14数値の自動化/UI/保存/文書/試験を新項目へ統一。画面比率合わせは長さを保持して潰れ具合だけを編集。
- 整理: 軸倍率をRadialRays.axisScaleへ集約し、光線と中心光で共有。数値の編集刻みをswitchへ整理、潰れ具合は0.25%刻み。旧width/heightキーと自動化識別子を除去。
- 検証: 関連7件成功（/tmp/my-movie-rays-shape-test.log）。正負の潰れ具合、長さと形状の独立性、描画画素、数値UI、保存/履歴、MP4、60秒分の最大負荷を確認。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-rays-shape-build.log）。最新dist/MV Studio.app生成、署名検証成功。
- 次: 最新appを再起動し、中心からの長さと潰れ具合を利用する。実行中処理なし。
- 既存未コミット変更は保持。未解決障害なし。

# 放射光線の実装（完了）

- 最終更新: 2026-11-19 JST。承認済みdocs/RADIAL_RAYS.mdを実装。
- 要件・完了: 独立演出「放射光線」。楕円形の加算光線、白い中心光/にじみ、固定seedのコマ切替、14数値の共通キー/音楽同期、色、再抽選、画面比率合わせ、保存/履歴/削除/トリムを接続。
- 変更: RadialRays.swift、RadialRaysTests.swift新規。ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal、README/docs/RADIAL_RAYS/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。既存の未コミット変更を保持。
- 整理: 形状/時計/比率調整をRadialRaysへ集約。UIはDragValueFieldと既存確定経路を再利用。最小1pxの比率合わせ、巨大な有限時刻の乗算前の時計縮約、画面距離によるにじみを確認。
- 検証: 関連7件成功（/tmp/my-movie-rays-related.log）。最終全体187件、外部Spineサンプル1件スキップ、失敗0（/tmp/my-movie-rays-full.log）。モデル/保存/数値UI/色通知/自動化/削除と履歴/左トリム/縮小/マスク/MP4画素とPTSを確認。生成PNG /tmp/my-movie-rays-default.png を目視確認。
- 負荷: 128本×3段、最大にじみ、1800フレーム（60秒分）の最終GPU p95約19.12ms、最大約22.53ms。環境依存。長時間MP4、実素材の手動GUI、長時間メモリ推移は未測定。
- ビルド: 初回は制限環境のdsymutil拒否（/tmp/my-movie-rays-build.log）。アクセス可能な環境で ./scripts/build-app.sh 成功（/tmp/my-movie-rays-build-access.log）、最新dist/MV Studio.app生成。署名検証、同梱Scene.metal一致、git diff --check成功。
- 実行中処理・未解決障害なし。次: 最新appを再起動し「画像・演出 → 追加演出 → 放射光線」で利用する。空クリップでは単色背景を無効にすると光だけを重ねられる。

# 放射光線の設計（完了・未実装）

- 最終更新: 2026-11-19 JST。
- 目的・要件: 参考画像のように中心から激しく広がる光線を設計する。加算ブレンド、解像度に合わせた楕円形への拡張。今回は設計のみ。
- 完了: docs/RADIAL_RAYS.mdに独立演出、楕円変換、中心光/にじみ、固定seedのコマ切替、14自動化数値、保存/履歴/合成、実装順と受入条件を記録。IMAGE_EFFECTSとAGENTSへ参照追加。
- 整理: 確定要件と提案値、静止参考と動作案、論理座標と出力解像度、既存集中線２との責務を区別。既存未コミット変更を保持。
- 変更: docs/RADIAL_RAYS.md新規、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。
- 検証: 既存の加算pipeline・段描画・共通編集構成と設計を照合。文書参照先の存在、14項目の対応、git diff --check成功。
- 未実施: 実装、描画比較、性能測定。コード変更なしのためテスト・app再生成は対象外。今回の実行中処理・障害なし。
- 次: 実装依頼時にRadialRaysの固定seed形状生成と楕円/時刻評価テストから着手し、描画・共通編集へ接続する。

# 直線効果線の長さ操作単位（完了）

- 最終更新: 2026-11-19 JST。要件: 長さの表示を1/10、同じドラッグ量で実寸変化を10倍にする。
- 実装・整理: ImageEffectsEditor.numericで速度と長さの10倍変換・単位表示を共通化。長さ表示80=800px、範囲1〜384。保存/キー/描画のpx値は保持。
- 検証: 関連8件成功（/tmp/my-movie-straight-length-test.log）。直接入力100→1000px、3目盛り→30px、取消・初期化、速度編集・描画・MP4を確認。git diff --check成功。
- 変更: ImageEffectsEditor、StraightLinesTests、docs/STRAIGHT_LINES、AGENTS、PROGRESS。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-straight-length-build.log）。最新dist/MV Studio.app生成、署名検証成功。
- 実行中処理・障害なし。次: appを再起動し直線効果線の長さノブを利用する。

# 直線効果線の不透明度ばらつき（完了）

- 最終更新: 2026-11-19 JST。要件: まばらな明度低下を不透明度低下へ変更。集中線３は対応済みのため、残る直線効果線を対象とする。
- 実装: 直線効果線の芯のalphaと発光光量へ線ごとの倍率を乗算し、指定RGBを維持。UIは不透明度のばらつきへ変更。
- 整理: Swift/Metalの描画属性名をopacityScaleへ統一し、仕様書・知見を更新。保存toneVariationとキー識別子は維持。既存変更を保持。
- 検証: 関連19件成功（/tmp/my-movie-straight-alpha-test.log）。白背景上の黒/赤の透過画素、クリップ不透明度乗算、保存/キー/同期/トリム/UI/マスク/MP4、既存集中線2種類を確認。git diff --check成功。
- 変更: StraightLines、Scene.metal、EffectAutomation、StraightLinesTests、docs/STRAIGHT_LINES、AGENTS、PROGRESS。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-straight-alpha-build.log）。最新dist/MV Studio.app生成、署名検証・同梱Scene.metal一致を確認。
- 実行中処理・障害なし。次: 最新appを再起動して直線効果線を利用する。実ユーザー素材の手動GUIは未検証。

# 直線効果線の速度操作単位（完了）

- 最終更新: 2026-11-19 JST。要件: 速度の表示を1/10、ドラッグの実速度変化を10倍へ変更。
- 方針: インスペクターの表示/入力境界で10px/秒単位へ変換し、保存値・描画・キーのpx/秒を維持する。
- 実装・整理: ImageEffectsEditor.numericで表示範囲・初期値・読書きの倍率変換を集約。表示初期160、範囲0〜800、1目盛りで10px/秒。共通の数値欄と保存経路を再利用。
- 検証: StraightLinesTests/DragValueFieldTestsの7件成功（/tmp/my-movie-straight-speed-test.log）。直接入力200→2000px/秒、3目盛り→30px/秒、取消・中ボタン初期化、描画・MP4等を確認。git diff --check成功。
- 変更: ImageEffectsEditor、StraightLinesTests、docs/STRAIGHT_LINES、AGENTS、PROGRESS。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-straight-speed-build.log）。最新dist/MV Studio.app生成、署名検証成功。
- 実行中処理・障害なし。次: appを再起動し直線効果線の速度ノブを利用する。

# 集中線３の不透明度ばらつき（完了）

- 最終更新: 2026-11-19 JST。要件: 線ごとの明度低下を不透明度低下へ変更。
- 方針: 色を維持して乱数倍率をalphaとpremultiplied RGBへ適用。既存保存/キーの識別子と値は継続使用し、UI説明を更新。
- 実装・整理: shaderの乱数倍率をRGB明度からalphaへ移し、premultiplied RGBを同じalphaで生成。インスタンス名をopacityScaleへ揃えた。UIを「不透明度のばらつき」へ更新し黒色の旧制約説明を削除。保存toneVariation/sharpToneVariationは既存設定/キーの識別子として保持。
- 変更: SharpFocus/Scene.metal/EffectAutomation/ImageEffectsEditor/SharpFocusTests、README/docs/SHARP_FOCUS_LINES/AGENTS/PROGRESS。
- 検証: 関連13件成功（/tmp/my-movie-sharp-alpha-final-test.log）。黒/赤の背景透過と色維持をGPU画素で比較、クリップ不透明度乗算・保存・キー/同期・トリム・UI・マスク・MP4を確認。初回の新規テストでBGRAの赤チャンネル参照誤りを修正後に成功。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-sharp-alpha-build.log）。最新dist/MV Studio.app生成、署名・同梱shader一致・git diff --check成功。
- 実行中処理・障害なし。次: 最新appを再起動して集中線３を利用。実ユーザー素材のGUIは未検証。既存変更を保持。

# 直線効果線の実装（完了）

- 最終更新: 2026-11-19 JST。承認済み仕様を実装。既存変更を保持し、11数値・色・再抽選・保存/履歴/同期・Metal描画を接続する。
- 実装: StraightLines.swiftの決定的な循環、11項目の共通自動化、色/再抽選UI、芯と発光のMetalインスタンス合成、保存version10・位相トリムへ接続。
- 整理: 属性/周期計算を専用モデルへ集約。共通数値欄の刻みを明示し、太さ0.5px編集を追加。既存集中線の描画を維持。
- 関連検証: 新規5件成功（/tmp/my-movie-straight-related.log）、既存SharpFocus7件成功。MP4時刻/画素、色パネル通知、保存/キー/同期/トリム、縮小/発光/遮蔽を確認。/tmp/my-movie-straight-default.pngを目視確認。最大300本2段の試験GPU約2.4ms（環境依存）。
- 全体検証: 178件、外部Spineサンプル1件スキップ、失敗0（/tmp/my-movie-straight-full.log）。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-straight-build.log）。最新dist/MV Studio.app生成、codesign検証と同梱Scene.metal一致を確認。
- 実行中処理・障害なし。次: 最新appを再起動し「追加演出 → 直線効果線」で利用する。
- 変更: StraightLines/StraightLinesTests新規、ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal、README/docs/STRAIGHT_LINES/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。実素材の手動GUI/長時間再生は未検証。

# 集中線３の内外端調整（完了）

- 最終更新: 2026-11-18 JST。要件: 内端は中心付近へ不均一に寄せ、外端は画面端まで連続させる。
- 方針: 中央の一律の空白をなくし、幅/高さを内端の分布範囲として使う。内端乱数は中心寄りに偏らせ、外端の短縮乱数を廃止。
- 実装/整理: 内端乱数を2乗して中心寄りに偏らせ、固定中央マスクと不要なシェーダーデータを削除。外端は画面外まで伸長。分布範囲のUI名・仕様書・AGENTSを更新。既存変更は保持。
- 変更: SharpFocus/EffectAutomation/MetalSceneRenderer/Scene.metal/SharpFocusTests、docs/SHARP_FOCUS_LINES/AGENTS/PROGRESS。
- 検証: 関連12件成功（/tmp/my-movie-sharp-endpoints-final-test.log）。内端距離と中央/画面端の画素、複数中心/時刻/ばらつき、既存集中線、保存/同期/トリム/マスク/MP4を確認。git diff --check成功。生成PNG /tmp/my-movie-sharp-default.pngで内端が中心近くに散り外端が途切れないことを目視確認。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-sharp-endpoints-build.log）。署名検証・同梱シェーダー一致・git diff --check成功。
- 実行中処理・障害なし。次: 最新appを再起動して集中線３を利用する。実ユーザー素材の手動GUIは未検証。

# 直線効果線の仕様検討（完了・未実装）

- 最終更新: 2026-11-18 JST。要件: 添付画像のような直線の効果線について角度・出現本数などを設定できる仕様を考える。今回は設計のみ。
- 方針: 平行線が画面を横切る独立演出。静止画像で確認できる外観と、提案する動作・初期値を区別する。
- 既存のコード・文書の未コミット変更は保持。前作業のapp生成状態は下記記録を保持し、今回の設計の完了とは分ける。
- 完了: docs/STRAIGHT_LINES.mdに11数値の設定案、方向と本数の意味、決定的な循環、時計と自動化の制約、合成・保存案・受入条件を記録。IMAGE_EFFECTSへ参照、AGENTSへ知見を追加。
- 整理・検証: 静止参考と動作案、ユーザー要件と提案値、表示候補数と見える本数を区別。11数値の対応と文書参照を確認、git diff --checkで検証。
- 変更: docs/STRAIGHT_LINES.md、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。コード変更なし、テスト・app再生成は対象外。実画比較・性能は未検証。
- 次: 実装依頼時に固定seedの形状・循環のテストから着手し、共通編集/保存/描画へ接続する。今回の実行中処理・障害なし。

# 集中線３の実装（完了）

- 最終更新: 2026-11-18 JST。要件: 設計を独立した「集中線３」として追加する。
- 実装: sharpFocusモデル、一定幅本体/短い尖端/白グレー濃淡、11数値のキー/音楽同期、固定更新頻度、色、有効/削除、決定的なシークと左トリム、保存version10・既存履歴へ接続。
- 整理: FocusLineGeometryへ既存集中線と共通の時計・画面端/楕円交点計算を抽出。形状生成と専用Metal被覆率を分離、既存演出を維持。
- 変更: SharpFocus/FocusLineGeometry/SharpFocusTests新規、ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal/FocusLines、README/docs/FOCUS_LINES/docs/IMAGE_EFFECTS/docs/SHARP_FOCUS_LINES/AGENTS/PROGRESS。既存の放射ブラー等の未コミット変更を保持。
- 検証: 関連11件成功。整理後の全172件、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-sharp-full.log）。保存・キー/同期・トリム・UI色通知・中央空白/縮小/不透明度/マスク・MP4画素/時刻を確認。git diff --check成功。
- 描画: /tmp/my-movie-sharp-default.pngで白/グレー、一定幅、尖端、中央空白を目視確認。最大本数2段の試験GPU最大約2ms（環境依存、保証値ではない）。実ユーザー素材の手動GUIと長時間再生の主観評価は未実施。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-sharp-build.log）。署名検証・同梱Scene.metal一致・git diff --check成功。
- 実行中処理・障害なし。次: 最新appを再起動し「追加演出 → 集中線３」で利用する。

# シャープな集中線の設計（完了・未実装）

- 最終更新: 2026-11-18 JST。要件: 添付画像のような輪郭のはっきりした集中線を設計する。コード実装は今回の範囲外。
- 完了: docs/SHARP_FOCUS_LINES.mdに、既存集中線へのシャープ形状追加案、一定幅の本体/短い尖端、内外端のばらつき、白/グレーの濃淡、設定値、決定的な時刻評価、合成/遮蔽、保存/履歴/自動化、受入条件を記録。
- 整理: ユーザー要件と提案値、静止参考から分かる形状と提案する動き、既存の実装済み仕様と今回の未実装案を分離。既存未コミット変更は保持。
- 変更ファイル: docs/SHARP_FOCUS_LINES.md新規、docs/FOCUS_LINES.md・docs/IMAGE_EFFECTS.mdへ参照追加、AGENTS.md・PROGRESS.mdへ記録。
- 検証: 既存FocusLines/描画経路との整合、参照先の存在、git diff --check成功。描画比較・GPU測定は未実施。文書のみのためテスト・app再生成は不要。
- 未解決の障害・実行中処理なし。次: 実装依頼時は形状モデルと固定seedの静止描画から実装し、共通編集/保存/MP4へ接続、整理・検証後にappを生成する。

# 放射ブラー品質改善（完了）

- 最終更新: 2026-11-18 JST。要件: docs/RADIAL_BLUR_QUALITY.mdの方法を実装。
- 方針: 固定区間の中点積分、中心越え抑制、1px目標の適応密度、上限256、固定ペアジッター、専用Metal。最大回数は既存設定を保持し新規256。
- 実装: 固定区間の中点積分・中心越え抑制・1px目標密度・上限256・固定ペアジッターを単一Metal pipelineへ集約。CI生成カーネルを削除。前処理がなければMetal配置面を直接読む。
- 個別検証: 放射ブラー5件成功（/tmp/my-movie-radial-quality-final.log）。CPU4096/8192点参照、透明パディング、線形勾配、時間非依存を確認。1080p細線のRMSは64/128/256で0.008353/0.005640/0.002531、ジッターOFFは256で0.002806。GPUは単層約12/19/25ms（実行時環境、保証値ではない）。
- 整理: 数式・uniformとMetal描画を専用責務へ集約。前処理不要時のCIコピーを除去、中間面の再利用と不要時解放を確認。
- 全体検証: 全166件、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-radial-quality-full.log）。複合フィルター・3段・シーク/キャッシュ破棄・MP4を確認。3段縮小プレビューGPU約5ms。生成PNG /tmp/my-movie-radial-quality-preview.pngを目視確認。
- 多重解像度は横方向の細部をぼかさないため今回は未採用。強いブラーの残像・GPU負荷の制約をdocs/RADIAL_BLUR_QUALITY.mdへ記録。
- 変更: RadialBlurRenderer/Scene.metal/MetalSceneRenderer/ImageEffects/EffectAutomation/RadialBlurTests、README/docs/IMAGE_EFFECTS/docs/RADIAL_BLUR_QUALITY/AGENTS/PROGRESS。既存の他変更は保持。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-radial-quality-build.log）。署名・同梱Scene.metal一致・git diff --check成功。
- 実行中処理・障害なし。実ユーザー素材での手動GUI比較は未実施。次: 最新appを再起動し、既存クリップは最大サンプル回数256で確認する。

# 放射ブラー品質改善の検討（完了・未実装）

- 最終更新: 2026-11-18 JST。要件: 品質向上の方法を検討する。今回は実装変更を行わず、現行式・描画経路・テストを調査して改善案を文書化する。
- 確認: 固定2〜64点の等間隔平均、サンプル数依存の終端位置、UV距離による画面比依存、全面ROI、回数別CIカーネル生成。
- 完了: docs/RADIAL_BLUR_QUALITY.mdへ区間独立化・適応密度・固定ジッター・Metal・多重解像度の優先順位、式の数値見積もり、受入確認と一次資料を記録。AGENTSへ参照を追加。
- 整理: 元の見た目を変える仕様と積分精度改善、画質と性能対策、コード上の事実と未検証の提案を分離。
- 検証: 文書と現行コードの整合・git diff --check成功。実画比較・GPU時間は未測定。文書のみのためテスト/appビルドは未実行。実行中処理・障害なし。
- 次: 実装する場合は高密度参照と細線素材を用意し、区間独立化と64/128/256点の比較から開始する。

# 放射ブラー追加（完了）

- 最終更新: 2026-11-18 JST。要件: 提供シェーダーの距離依存放射ブラーを追加。
- 方針: ガウスブラーと並ぶ追加演出。強さ0〜100%、サンプル2〜64（整数、初期16）、中心X/Yは1080p左上座標。保存・自動化・共通描画へ接続。
- 実装・整理済み: radialBlurモデル/共通パラメーター/UI/描画キャッシュへ接続。専用RadialBlurRendererへ式を集約し、カーネルは必要時に生成・再利用。
- 検証: 関連26件成功（/tmp/my-movie-radial-related.log）。2/16/64サンプルの提示式比較、透明部分、合成キャッシュ、保存、自動化、UI追加/無効/削除を確認。制限環境ではGPU結果が0になるためmacOSサービスへアクセスできる環境で再検証。
- 変更: ImageEffects/EffectAutomation/ImageAnimation/ImageEffectsEditor/MetalSceneRenderer、RadialBlurRenderer/RadialBlurTests新規、docs/IMAGE_EFFECTS/AGENTS/PROGRESS。
- ビルド: 制限環境のdsymutil拒否後、システムアクセス可能な環境で./scripts/build-app.sh成功。最新dist/MV Studio.app生成（/tmp/my-movie-radial-build.log）。git diff --check・署名検証成功。
- 実行中処理・障害なし。実ユーザー素材による手動GUI操作は未検証。次: appを再起動し追加演出→放射ブラーで強さを上げて利用する。
- 既存作業は下記に保持。

# レンズフレア自動移動（完了）

- 最終更新: 2026-11-18 JST。要件: 自動移動をON可能にする。有効中の位置オートメーションは不要。
- 方針: 初期OFF、元のsin(t)/sin(0.913t)軌道をクリップ時計で評価。左トリムの位相を保持、X/Y入力は無効化し設定は保持。
- 実装: LensFlare/MetalSceneRenderer/ImageAnimation/ImageEffectsEditor、LensFlareTests、docs/IMAGE_EFFECTS/AGENTS。初期OFFを保持し、ON時も大きさ・強さの自動化は利用可能。
- 整理: 元シェーダー座標への変換と時計をLensFlare.sourcePositionへ集約、UIは既存の編集確定経路を利用。
- 検証: フレア6件成功（/tmp/my-movie-flare-auto-test.log）。式一致・保存・既存設定のOFF読込・UI切替・描画変化・シーク再現・左トリム位相・自動移動ONのMP4を確認。git diff --check成功。
- テスト開始時に既存VignetteTestsの括弧不足でコンパイル失敗。欠けた閉じ括弧1つを補って検証を再開した。他の作業内容は保持。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-flare-auto-build.log）。署名検証・git diff --check成功。実行中処理・障害なし。
- 次: 最新appを再起動し、追加演出→レンズフレア→自動移動をONにする。
- 未検証: 実ユーザー素材による手動GUI操作。

# Vignetteの画面比率対応（完了）

- 最終更新: 2026-11-18 JST。要件: 解像度の縦横比に沿った形状にする。既存変更を保持。
- 方針: キャンバスの半幅/半高さで座標を正規化し、画面と同じ縦横比の楕円へ変更。四隅の相対距離と3数値/光学風曲線は維持。
- 現状確認: 楕円正規化のコード/文書/横長・縦長・正方形の参照テストまで反映済み。既存6件成功ログ /tmp/my-movie-vignette-aspect-tests.log を確認。
- 整理: 半幅/半高さの正規化と最小遷移幅の解像度依存性を確認。共通のVignetteRendererを維持し、制約コメントを現仕様へ更新。
- 検証: 横/縦の同じ割合で減光が一致する統合描画試験を追加。関連7件（3比率/倍率/透明/余白/MP4/UI/保存）成功、ログ /tmp/my-movie-vignette-aspect-final.log。PNG /tmp/my-movie-vignette-preview.pngで横長楕円を目視確認。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-vignette-aspect-build.log）。署名検証・git diff --check成功。
- 変更: VignetteRenderer/VignetteTests、docs/IMAGE_EFFECTS/VIGNETTE_QUALITY/AGENTS/PROGRESS。他の変更を保持。
- 障害・実行中処理なし。実ユーザー素材の手動GUI操作は未検証。次: 最新appを再起動して楕円形状を利用する。

# 色収差の時間変動改善（完了）

- 最終更新: 2026-11-18 JST。要件: 提供シェーダーの4周波数の積・3乗によるずれと減光を再現。
- 方針: ずれ量は1080p基準pxの係数、初期96px（画面幅の5%）。角度を維持。クリップ相対時刻と左トリム位相で評価し、評価結果をキャッシュに含める。透明度を維持する。
- 実装: 時間波形/減光/サンプル方向/左トリム位相/保存を接続。整理で評価結果とCI処理をChromaticAberrationRendererへ分離し、静的処理から時間依存のSampleキャッシュへ変更。
- 検証: 関連4テスト成功（/tmp/my-movie-chromatic-pulse-tests.log）。式一致/シーク/左トリム/保存/0/無効/UIを確認。減光画素検証を含む全156テスト・外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-chromatic-pulse-full.log）。
- 変更: ImageEffects/ImageAnimation/MetalSceneRenderer、ChromaticAberrationRenderer新規、ChromaticAberrationTests、README/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-chromatic-pulse-build.log）。署名・git diff --check成功。描画PNGを目視確認。
- 制約: 実ユーザー素材での手動GUI操作は未検証。実行中処理・障害なし。
- 次: 最新appを再起動し、時間変動する色収差を利用する。

# レンズフレア実装（完了）

- 最終更新: 2026-11-18 JST。提供シェーダーを参考に追加演出を実装。既存未コミット変更を保持。
- 方針: 光源X/Y・大きさ・強さ、固定ノイズ、画面座標の加算合成。保存・キー・音楽同期・共通出力へ接続。
- 実装済み: LensFlare.swift、ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal。README/docs/IMAGE_EFFECTS/AGENTS更新。
- 整理: パラメーター定義と数値UIは共通経路を利用し、ゴースト計算をシェーダー関数へ集約。未使用の参照コードと背景減算は含めない。
- 検証: 全154件・外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-flare-full.log）。追加MP4を含むフレア4件も成功（/tmp/my-movie-flare-final.log）。描画PNG /tmp/my-movie-lens-flare-preview.png を目視確認。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-flare-build.log）。署名・同梱シェーダー一致・git diff --check成功。実行中処理・障害なし。
- 次: 最新appを再起動し、追加演出→レンズフレアを利用する。
- 制約: ユーザー素材による手動GUI操作は未検証。

# Vignette品質改善（完了）

- 最終更新: 2026-11-18 JST。要件: 検討書に沿って品質改善を実装する。既存未コミット変更は保持。
- 方針: 3数値の操作を維持し、専用CIカーネルで連続する光学風減衰へ変更。最終sRGB/Rec.709変換後に固定画素ノイズを加え8bit量子化の縞を緩和。
- 実装: VignetteRendererへ1/(1+t²)²のリニアRGB減衰を分離。既存3数値/保存/自動化を維持し、Scene.metalの最終出力にRGB共通・静止ディザを追加。
- 検証: 出力ディザの平均/最大量子化誤差/中立色/黒白/再現、減衰/シーク/UI/MP4テスト成功。参照画像の色空間とbitmapの上下方向を修正後、透明度/全色/倍率/余白のCPU参照比較成功（/tmp/my-movie-vignette-quality-reference.log）。
- 整理: 減衰を独立した責務へ移し旧マスク/色行列合成とforce unwrapを削除。範囲外で減衰を切らず連続性を維持。実装仕様をdocs/IMAGE_EFFECTS/VIGNETTE_QUALITY・AGENTSへ反映。
- 全体検証: 全151テスト・外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-vignette-quality-full.log）。PNG /tmp/my-movie-vignette-preview.png と /tmp/my-movie-vignette-quality-dark.pngを目視確認。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-vignette-quality-build.log）。署名・同梱Scene.metal一致・git diff --check成功。
- 未検証: 実ユーザー素材での手動GUI操作・写真素材による主観比較。動画圧縮後のバンディング完全除去は保証しない。障害・実行中処理なし。
- 次: 最新appを再起動しVignetteを利用。既存の設定も新曲線で描画されるため見た目は変化する。
- 変更: VignetteRenderer.swift/OutputDitherTests.swift新規、MetalSceneRenderer/Scene.metal/VignetteTests、README/docs/IMAGE_EFFECTS/VIGNETTE_QUALITY/AGENTS/PROGRESS。既存の他変更を保持。

# Vignette品質改善の検討（完了・未実装）

- 最終更新: 2026-11-18 JST。要件: 提供された光学減衰/色空間/ディザ/レンズ演出案を検討する。
- 完了: 現行実装を確認しdocs/VIGNETTE_QUALITY.mdに改善優先度、数式、出力ディザ、色管理、検証基準を記録。現状はlinear sRGB/RGBAh/rgba16Float、ブルーム前適用。ACES・放射状色収差・周辺ブラーは別途検討。
- 整理: 光学式と演出用の近似、ヴィネット処理と最終出力品質機能を分離。既存のクロスグレアなどの作業は変更しない。
- 検証: 文書参照・git diff --check。コード未変更のためテストとapp再生成は対象外。画質/性能の改善は未検証。
- 次: 実装依頼時にカーブの比較画像から式/既定値を確定し、専用カーネル→出力ディザ→検証→app生成。今回の実行中処理・障害なし。

# クロスグレア実装（完了）

- 最終更新: 2026-11-18 JST。設計案の実装を依頼。既存変更を保持しモデル/UI/自動化/GPU生成/共通合成を接続する。
- 実装: モデル/5数値/共通UI/キー/音楽同期、Metal方向別畳み込み、素材/拡大ループ共通合成、キャッシュへ接続。整理で数値UIの定義を共通numericへ集約。
- 検証: 新規4テスト成功（/tmp/my-movie-cross-tests.log）。PNGを目視確認。制限内のMetal不可は権限付き実行で解消。
- 検証追加: CPU参照全画素比較/透明RGB漏れ/最大3段/MP4を含む全146テスト成功（外部Spineサンプル1件スキップ、/tmp/my-movie-cross-full.log）。最大3段GPU初回235〜259ms/再描画148〜162msで30fpsは未達。フル解像度の画質を維持し制約を文書化。
- 整理: UI数値を共通numericへ集約、強さを生成キーから分離、実テクスチャ寸法で保持メモリ計算、演出消失/cache破棄時の作業面解放を追加。
- 最終検証: 全147テスト成功、外部Spineサンプル1件スキップ（/tmp/my-movie-cross-full-final.log）。クロスグレア8件はMP4/CPU参照/合成/シーク/UI/保存を含む。最終最大設定初回GPU14.5秒の遅延（原因未特定）、再描画170msを観測し文書に追記。
- ビルド: 制限内dsymutil拒否後、権限付き ./scripts/build-app.sh 成功。最新dist/MV Studio.app生成済み（/tmp/my-movie-cross-build-final.log）。署名検証/同梱Scene.metal一致/git diff --check成功。
- 変更: CrossGlareRenderer/CrossGlareTests新規、ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal、docs/CROSS_GLARE/IMAGE_EFFECTS、README/AGENTS/PROGRESS。
- 未検証: 実ユーザープロジェクトの手動GUI操作と動画/Spineを用いた演出専用の画素比較。最大設定3段の再生負荷は仕様書へ記録。実行中処理・ビルド障害なし。
- 次: 最新appを再起動し、追加演出→クロスグレアを利用する。

# クロスグレア設計（完了・未実装）

- 最終更新: 2026-11-18 JST。要件: クロスグレア演出を実装する設計を考える。今回は文書のみ。
- 完了: 既存ブルーム/素材加工/合成/自動化を調査。docs/CROSS_GLARE.mdへ対象、5数値の提案、固定描画順、方向別GPU畳み込み、透明合成、マスク、キャッシュ/メモリ、保存/UI、自動化、実装順と受入検証を記録。
- 変更: docs/CROSS_GLARE.md新規、docs/IMAGE_EFFECTS.mdに参照、AGENTS.mdへ設計の所在を追記。本項目以外の既存変更は保持。
- 整理: ブルームとの抽出規約共有、方向ごとの独立処理、光量正規化、生成条件と合成強さのキャッシュ分離を設計へ反映。
- 検証: 文書参照とgit diff --check成功。コード未変更のためテスト・app再生成は対象外。描画品質・性能は未測定。
- 未解決: 数値/対象/方式は提案段階。実装は未着手。障害・実行中処理なし。
- 次: 実装依頼時は設計書に沿ってモデル/UI/自動化、GPU生成/合成、整理、受入検証、app生成を行う。

# 色収差追加（完了）

- 最終更新: 2026-11-18 JST。要件: 色収差演出を追加。既存変更を保持。
- 方針: 赤/青を逆方向に分離。ずれ量0〜100px（1080p基準、初期8）、角度±180°（初期0）。保存・共通数値UI・自動化・共通出力へ接続。
- 実装: モデル/2数値UI/自動化/キャッシュ/共通描画を接続。整理で既存フィルター経路と数値定義を再利用。ドキュメント更新。
- 検証: 全139テスト、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-chromatic-full-final.log）。新規3件で保存/自動化/入力検証/UI/描画/角度/0px/無効/キャッシュ更新を確認。PNG /tmp/my-movie-chromatic-preview.pngを目視確認。初回画素テストの座標と背景色期待値を修正済み。
- 変更: ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer、ChromaticAberrationTests、README/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。
- ビルド: 制限内dsymutil拒否後、権限付き./scripts/build-app.sh成功。最新dist/MV Studio.app生成（/tmp/my-movie-chromatic-build-final.log）。署名検証・git diff --check成功。
- 次: 最新appを再起動し、追加演出→色収差を利用する。
- 未検証: 実ユーザープロジェクトでの手動GUI操作。
- 障害・実行中処理なし。

# Vignette追加（完了）

- 最終更新: 2026-11-18 JST。要件: Vignette演出を追加。既存変更を保持。
- 方針: クリップの変形後、色調補正後・ブラー前に中心基準の周辺減光。強さ/範囲/ぼかし、共通数値UI・自動化・保存・出力へ接続。
- 実装: モデル/3数値UI/自動化/描画/キャッシュを接続。整理でフィルター判定をImageKey.needsFilteringへ共通化。README/docs/AGENTSを更新。
- 初回検証: 保存/自動化成功、描画は制限内Metal不可。制限外で全テスト実行中（/tmp/my-movie-vignette-full.log）。
- 変更: ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer、VignetteTests、README/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。
- 検証: 全136テスト、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-vignette-full.log）。3新規テストで保存/自動化/検証/UI/強さ変更/キャッシュ/透明重ね合わせを確認。PNG /tmp/my-movie-vignette-preview.pngを目視確認。初回描画テストのID重複を解消。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成。ログ /tmp/my-movie-vignette-build.log。署名検証・git diff --check成功。
- 未検証: 実ユーザープロジェクトでの手動GUI操作。障害・実行中処理なし。
- 次: 最新appを再起動し、追加演出→Vignette（周辺減光）を利用する。

# ワープ航行の実装（完了）

- 最終更新: 2026-11-18 JST。提供Warp Speed 2をMetalへ移植。速度・拡大率・明るさ・不透明度、保存/自動化/左トリム/共通出力に対応。既存変更を保持。
- 実装済み: WarpFlight、4数値の共通UI/自動化、保存/トリム/Metal合成。整理でuniform設定は既存drawFullscreenEffectを再利用し、未使用入力を追加せずパラメーターを集約。
- 検証: 全132テスト成功（外部Spineサンプル1件スキップ）、ログ /tmp/my-movie-warp-full.log。追加UIを含む最終3テスト成功（/tmp/my-movie-warp-final.log）。PNG /tmp/my-movie-warp-preview.png を目視確認。制限環境のMetal不可は権限付き実行で解消。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成（/tmp/my-movie-warp-build.log）。署名検証・同梱Scene.metal一致を確認。
- 変更: WarpFlight.swift/WarpFlightTests.swift新規、ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal、README/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。
- 未検証: 実プロジェクトの手動GUI操作、1080p長時間性能。障害・実行中処理なし。
- 次: 最新appを再起動し、追加演出「ワープ航行」を利用する。

# 拡大ループの素材適用（完了）

- 最終更新: 2026-11-18 JST。要件: 人物描画を削除し、現在の配置画像へ拡大/回転/クロスフェードを適用。
- 方針: 加工済み素材のサンプル座標を変換し、通常素材描画を置き換える。不透明度0は元画像、中心X/Yは1080p座標で指定。
- 実装: 人物シェーダーを全削除。通常素材描画をzoomLoopImageへ切替、6数値（中心X/Y追加）を共通自動化/UIへ接続。不透明度0で元画像へ戻す。マスクは変換後へ適用。
- 整理: 元画像と拡大画像の読み取り（ブルーム含む）をsampleImageLayerへ共通化し、素材外を透明に統一。処理済み素材キャッシュは時刻と独立に再利用。
- 検証: 新規/更新5テスト成功（/tmp/my-movie-zoom-source-tests.log）。素材の色/向き・中心変更・時刻変化/シーク・左トリム・元画像復帰・空素材・自画像マスク・6数値UI/保存/キー・画像素材付きMP4を確認。PNGを目視確認。
- 全体: 全130テスト、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-zoom-source-full.log）。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-zoom-source-build.log）、最新dist/MV Studio.app生成。署名検証・同梱Scene.metal一致・git diff --check成功。
- 変更: ZoomLoop/ImageAnimation/EffectAutomation/MetalSceneRenderer/Scene.metal、ZoomLoopTests、README/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。既存の他変更は保持。
- 未検証: 実ユーザープロジェクトでの手動GUI操作・長時間性能。障害・実行中処理なし。
- 次: 最新アプリを再起動し、画像クリップの追加演出「拡大ループ」を利用する。

# 拡大ループの実装（完了）

- 最終更新: 2026-11-18 JST。要件: 添付の人物描画・拡大ループGLSLを追加演出へ移植。
- 方針: 原画と拡大/回転/クロスフェードをMetalで再現。4数値、保存、キー/同期、トリム、共通プレビュー/出力へ接続。既存変更は保持。
- 実装済み: ZoomLoopモデル・4数値自動化/UI・Metal人物描画・通常合成・トリム位相・保存。
- 整理: イラスト関数を専用structへ分離し未使用処理/uniformを除外。ハイライト中心のゼロ除算を防止。
- 初回検証: 新規2テスト成功（/tmp/my-movie-zoom-loop-tests.log）。保存/キー/トリム/描画再現/時刻変化/透明化。初回のキャッシュ権限制限と生成したkey path名の誤りは解消済み。
- 全体検証: 全129テスト・外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-zoom-loop-full.log）。追加4件はUI追加/有効/削除/数値、MP4のPTSと人物画素を含む。PNG /tmp/my-movie-zoom-loop-preview.pngを目視確認。
- 整理後: 全画面シェーダーのuniform設定を共通化。関連9テスト成功（/tmp/my-movie-zoom-loop-final.log）。git diff --check成功。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-zoom-loop-build.log）。最新dist/MV Studio.app生成、署名検証・同梱Scene.metal一致・git diff --check成功。
- 変更: ZoomLoop.swift/ZoomLoopTests.swift新規、ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal、README/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。既存変更を保持。
- 未検証: 実プロジェクトの手動GUI操作、長時間性能。障害・実行中処理なし。
- 次: 最新appを再起動し「追加演出」→「拡大ループ」を利用する。

# 集中線２の実装（完了）

- 最終更新: 2026-11-18 JST。要件: 提供された放射状PerlinノイズのGLSLを追加演出「集中線２」として実装。
- 方針: ノイズ4層・10Hz時刻量子化・青/水色パレットをMetalへ移植。背景を保つ加算光として合成。速度/拡大率/明るさ/不透明度を共通編集/自動化へ接続。
- 実装: RadialFocusモデル・4数値の共通自動化/編集UI・有効/削除・Metal放射ノイズ・加算合成・phaseOffsetトリムを接続。保存version10。
- 全体検証: 全125テスト、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-radial-focus-full.log）。新規5件で保存/キー/トリム/10Hz再現/静止/非表示/UI/マスク/加算/MP4フレーム時刻と青い画素を確認。PNG /tmp/my-movie-radial-focus-preview.png を目視確認。
- 整理: 未使用のShadertoy uniformと行列を持たず、ノイズ/パレット関数と描画設定を分離。UIは共通numericとパラメーター一覧を再利用。
- 最終関連検証: 整理後コードで8テスト成功（/tmp/my-movie-radial-focus-final.log）。UndoTestsの4数値ドラッグ・自動保存/Undo/Redoも成功。
- 変更: RadialFocus.swift/RadialFocusTests.swift新規、EffectAutomation/ImageAnimation/ImageEffects/ImageEffectsEditor/MetalSceneRenderer/Scene.metal、UndoTests、README/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。既存未コミット変更を保持。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-radial-focus-build.log）。最新dist/MV Studio.app生成済み。署名検証・release/appのMach-O UUID一致・同梱Scene.metal一致・git diff --check成功。
- 次: 最新appを再起動し「追加演出」→「集中線２」を利用する。
- 障害・実行中処理なし。実プロジェクトの手動操作・長時間性能は未検証。

# 編集時プレビューちらつき修正（完了）

- 最終更新: 2026-11-18 JST。要件: 尺・演出変更のちらつきを解消する。
- 方針: 非同期取得前の全段消去を廃止し完成フレームを保持。同一静止素材は最新clip/slotへ同期更新。区間外/削除とプロジェクト切替は保持対象外。
- 実装: Appの編集/シーク時の空配列化を廃止。PreviewFrameReuseへ静止素材の再利用とclip/slot再結合を分離。表示済み素材のキーを別管理し、素材変更/再読込時の誤再利用を防止。動画/Spineは完成済みフレームを保持して最新世代のみ一括反映。
- 整理: 素材取得要求と表示中素材の識別を区別し、共通再利用判定を専用型へ集約。既存の世代照合/キャッシュを維持。
- 検証: 全120テスト成功、外部Spineサンプル1件スキップ（/tmp/my-movie-flicker-full-unrestricted.log）。新規単体2件と実App統合1件で素材同一性・最新値・段移動・30回連続変更・編集開始・シーク・削除・新素材の再取得判定を確認。制限内のMetal/メディア/ペーストボード失敗は制限外で解消。初回fixtureの未配置clip更新を修正。
- ビルド: 制限内のdsymutil拒否（/tmp/my-movie-flicker-build.log）は制限外で解消。./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my-movie-flicker-build-unrestricted.log）。署名検証・同梱Metal一致・git diff --check成功。
- 変更: App.swift、PreviewFrameReuse.swift、PreviewFrameReuseTests.swift、AGENTS.md、PROGRESS.md。既存変更を保持。
- 実行中処理・障害なし。実ユーザープロジェクトの手動操作とちらつきの動画計測は未実施。次: 最新appを再起動して尺/演出編集を利用する。

# 八芒星演出の実装（完了）

- 最終更新: 2026-11-18 JST。要件: 提供Octgramsシェーダーを追加演出「八芒星」として実装。
- 実装: 99ステップの反復距離場をMetalへ移植。速度/拡大率/明るさ/不透明度の共通数値UI・キー・音楽同期、有効/削除、version10保存、左トリム位相、プレビュー/出力の共通描画。
- 整理: UI生成は共通numericとパラメーター一覧を使用。モデル検証は共通範囲に集約。既存未コミット変更を保持。
- 変更: Octgrams.swift/OctgramsTests.swift新規、ImageEffects/ImageAnimation/EffectAutomation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal、README/docs/IMAGE_EFFECTS/AGENTS/PROGRESS。
- 検証: 全117テスト、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-oct-verified-tests.log）。新規2件でキー評価・保存・不正値・トリム・描画再現・時刻変化・非表示を確認。PNG /tmp/my-movie-oct-preview.pngを目視確認。
- 初回はテストのキー時刻と背景前提を修正して再実行。制限内Swiftキャッシュ書込失敗は一時キャッシュと制限外実行で解消。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-oct-build.log）。最新dist/MV Studio.app生成、署名検証・同梱シェーダー一致・git diff --check成功。
- 未検証: 実プロジェクトの手動GUI操作、八芒星固有のMP4画素比較、1080p長時間性能。実行中処理・障害なし。
- 次: 最新appを再起動し、画像・演出の追加演出から「八芒星」を選ぶ。

# 集中線エフェクトの実装（完了）

- 最終更新: 2026-11-17 JST。要件: docs/FOCUS_LINES.mdの仕様を実装し、検証・整理後にアプリ生成。
- 実装: ImageEffects.focusLines、9数値のキー/音楽同期、更新頻度0〜30の固定数値、色、有効/削除、固定seedとコマ切替、位相トリム、Metal輪郭AA・楕円除外・通常合成。保存version10。
- 整理: 集中線の描画を専用メソッドへ分離、数値UIの生成と描画テストのCanvasを共通化。無効/透明/長さ0は描画省略。GPUバッファ確保失敗は出力失敗へ伝播。
- 検証: 全115テスト、外部Spineサンプル1件スキップ・失敗0（/tmp/my-movie-focus-final-tests.log）。新規5テストで保存/同期/トリム/再現性/色/UI/マスク/半解像度/MP4のPTSと画素を確認。UndoTestsでドラッグ確定・自動保存・Undo/Redo・seed維持を検証。
- 描画確認: /tmp/my-movie-focus-preview.pngを目視確認。短時間の描画サンプルGPU最大約2.61ms（継続性能保証ではない）。
- 初回試験: 制限内はMetal/ペーストボード不可。制限外で解消。MP4テストの0サンプルバッファ処理を修正。EmptyClipTestsは既定同期に依存せずテスト内でレーンを作るfixtureへ修正して成功。
- 変更: FocusLines.swift、EffectAutomation/ImageAnimation/ImageEffects/ImageEffectsEditor/MetalSceneRenderer/Scene.metal、新規FocusLinesTestsと共通EffectTestCanvas、ShapeTests/EmptyClipTests/UndoTests、README/docs/AGENTS/PROGRESS。既存の他変更は保持。
- ビルド: ./scripts/build-app.sh成功（/tmp/my-movie-focus-build.log）。最新dist/MV Studio.app生成済み。署名検証、release/appのMach-O UUID一致、同梱Scene.metal一致、文書リンクとgit diff --checkを確認。
- 障害・実行中処理なし。ユーザーの実プロジェクトでの手動操作・長時間性能検証は未実施。
- 次: 最新appを再起動し「追加演出」→「集中線」を利用する。空クリップで透明に重ねる場合は単色背景を無効にする。

# 集中線エフェクトの仕様検討（設計完了・未実装）

- 最終更新: 2026-11-17 JST。要件: 漫画のような集中線を追加演出として表示する仕様を考える。今回は設計のみ。
- 完了: docs/FOCUS_LINES.mdへ見た目、設定値、コマ切替、音楽同期、合成・マスク、保存・トリム、実装構成・受入条件を記録。
- 提案: 中央に楕円の空白、先細り線、黒色・100本・12回/秒。固定seedと時刻で再現。更新頻度のみ固定、ほか9数値は共通キー・同期に接続。数値・方式はユーザー確定要件とは区別。
- 整理・確認: 素材変形と画面座標の分離、通常アルファ合成、空クリップの既定黒背景、自画像/下段マスクの対象を明記。更新頻度の可変時計を初期スコープから外して責務を整理。
- 変更: docs/FOCUS_LINES.md新規、docs/IMAGE_EFFECTS.md、docs/ARCHITECTURE.md、AGENTS.md、PROGRESS.md。
- 検証: 仕様案の相対リンク存在確認・git diff --check成功。文書のみのためコードテスト・アプリ再生成は対象外。
- 未解決: 仕様は提案段階。実装・画素検証・性能測定は未着手。障害・実行中処理なし。
- 次: ユーザーの仕様調整を反映する。実装依頼時はモデルと共通評価、静止描画から着手する。

# 図形演出とマスクの実装（完了）

- 最終更新: 2026-11-14 JST。要件: docs/SHAPES_AND_MASKS.mdの設計を実装。図形4種、独立マスク、自画像/直下固定段、数値オートメーション、保存version10。
- 現在: 実装・整理・検証・最新app生成を完了。既存の未コミット変更は保持。
- 方針: ShapeGeometryを共有し、下段対象はslotを描画層へ渡して解決。対象クリップは透明中間面へ描画し、加算粒子の背景透過率を保って合成する。
- 採用仕様: 長方形/三角形/楕円/星、図形と独立したマスク、直下固定段への適用、粒子の対象範囲、15数値のキー/音楽同期、version10。
- 完了単位: 共通形状/モデル/15数値の自動化、図形とマスクUI、slot付き描画層、Metal形状/マスク、選択中の輪郭ガイド、version10を実装。中間面は段ごとに再利用し描画責務を整理。
- 検証: 新規ShapeTests 4件成功（/tmp/my-movie-shapes-tests-unrestricted.log）。4形状/回転/座標/反転/ぼかし/強さ/粒子の対象範囲/直下段/不透明度/保存/実カラーパネル通知を確認。制限環境のMetal不可は制限外実行で解消。
- 全体検証: 全109テスト成功・外部Spineサンプル1件スキップ（/tmp/my-movie-shapes-full-tests.log）。図形/マスクを含む実MP4のPTS/画素比較成功。最終追加の関連検証はShapeTests+UndoTests 8件成功（/tmp/my-movie-shapes-qa-tests.log）、コピー関連2件も成功（/tmp/my-movie-shapes-final-tests.log）。履歴fixtureに図形を追加したため旧nil期待値を保持期待へ更新済み。
- 整理: drawClipに素材/粒子描画を集約、マスク対象の中間テクスチャを段ごとに再利用、固定の頂点数にはオートメーションメニューを出さない。素材配列が同じでも段変更でプレビューを再取得する。
- 追加検証: 半解像度・輪郭ガイドの動画除外・2つの下段マスクの独立性・動くマスクの再シークを確認。3段1080p/マスク/粒子の9時刻はエンコードCPU最大約0.60ms/GPU最大約5.58ms（継続性能の保証ではない）。星PNGを目視確認。UIキャッシュ画像 /tmp/my-movie-mask-inspector.png は配置を確認したが、オフスクリーンの標準ボタン描画は不完全。
- 変更: ShapeGeometry.swift/ShapeRenderer.swift/ShapeTests.swift新規、ImageEffects/EffectAutomation/ImageAnimation/ImageEffectsEditor/MetalSceneRenderer/Scene.metal/VisualRenderLayer/VisualFrameProvider/VisualEditor/PreviewView/App/ProjectFile/RGBColor、保存・コピー・出力・履歴の関連テスト、README/docs/AGENTS/PROGRESS。既存変更は保持。
- 最終確認: 保存した画像モードの起動時復元でも輪郭ガイドを有効にした。文書リンク検査・git diff --check成功。
- 最終検証: 起動/配置/終了のAppLifecycleTests 2件成功（/tmp/my-movie-shapes-lifecycle-tests.log）。署名検証成功。app内実行ファイルとreleaseのMach-O UUID一致、同梱Metalシェーダーはソースと一致。署名で実行ファイル自体のバイト列は変わるため単純cmpは使用しない。
- ビルド: 制限環境のdsymutil拒否で初回失敗（/tmp/my-movie-shapes-build.log）。制限外の ./scripts/build-app.sh 成功（/tmp/my-movie-shapes-build-unrestricted.log）、最新 dist/MV Studio.app生成済み。
- 未解決障害・実行中処理なし。外部Spineサンプルの任意試験は環境変数未指定でスキップ。ユーザーの実プロジェクトを使う手動GUI操作は未実施。
- 次: 最新appを再起動し、追加演出から図形/マスクを利用する。v9以前のプロジェクトは設計どおり対応外で、既存のバックアップして新規作成UIを使う。

# 図形演出とマスクの設計（設計完了・未実装）

- 最終更新: 2026-11-14 JST。目的: 長方形・三角形・楕円・星のサイズ/色指定、画像または下レイヤーへのマスク適用。今回は設計のみ。
- 確認: 現行ImageEffects、VisualTrackの段順、MetalSceneRendererの素材/粒子/前景合成、空クリップと単色背景。既存のコード・文書変更を保持。
- 完了: docs/SHAPES_AND_MASKS.mdにUI・共通形状・座標・対象解決・合成・オートメーション・保存version10案・実装順・受入条件を記録。
- 提案: 図形とマスクは独立。下は直下固定段で空段を飛ばさない。自画像は粒子対象外、下段は粒子込み。所有クリップの不透明度で下向きマスクを解除。ユーザー確定仕様とは区別。
- 整理: 形状定義の共有、対象解決と素材取得の分離、マスクとクリップ描画の責務、加算光の中間合成検証を明示。現行の直接合成では対象限定ができない点を記録。
- 変更: docs/SHAPES_AND_MASKS.md新規、docs/ARCHITECTURE.md、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。
- 検証: 文書リンク検査・git diff --check成功。文書のみでコードテスト/アプリ再生成は対象外。
- 未解決: 提案部分は未確定。実装・性能/画素検証は未着手。実行中処理・障害なし。
- 次: ユーザーの仕様調整を反映する。実装依頼時は共通形状と図形演出から着手し、自画像・下段マスクへ進む。

# ファイル名からのBPM読込み（完了）

- 最終更新: 2026-11-14 JST。要件: 音声名のbpm### / ###bpmを読込み時に反映。
- 方針: 新規音声のみ適用し保存済み設定を優先。大小文字・小数に対応、20〜300内の最初の有効指定を使用。
- 実装・整理: AudioFilenameへ抽出を分離し、新規読込みを既存restoreSceneSettingsへ接続。README/AGENTS更新。既存変更を保持。
- 検証: AudioFilenameTests 2件成功（/tmp/my-movie-filename-bpm-tests.log）。大小文字・小数・範囲境界・複数指定・桁の誤認・ディレクトリ除外を確認。git diff --check成功。
- 変更: App.swift、AudioFilename.swift、AudioFilenameTests.swift、README.md、AGENTS.md、PROGRESS.md。
- 生成: ./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my-movie-filename-bpm-build.log）。制限環境のdsymutil拒否は制限外実行で解消。署名検証成功。
- 次: 最新appを再起動し、bpm指定のある新規音声を選択する。実音声のGUI読込みは今回未実施。
- 実行中処理・障害なし。

# Spineオートメーション削除後の通常選択復帰（完了）

- 最終更新: 2026-11-14 JST。要件: アニメーションのオートメーション削除後は詳細パネルを通常のアニメーション選択へ戻す。
- 原因: removeLaneがブレンドをautomated=falseの固定混合として保持していた。
- 方針: 削除時はsingleへ戻す。切替は現在名、ブレンドは現在w<0.5ならA・それ以外B。sourceIn/loop/配置は維持し、既存commitでUI/保存/Undoへ反映。
- 修正・整理: removeLaneをsingleへ統一し、既存の詳細パネル更新を再利用。表示だけの例外処理は追加せず、固定混合の保持処理を削除。README/仕様/AGENTSを現仕様へ更新。
- 検証: 関連7テスト成功（/tmp/my-movie-spine-remove-tests.log）。A/B境界50%、通常選択への復帰、A/B欄と混合率欄の非表示、元のブレンド状態/削除状態のUI復元、sourceIn/loop/再生位置保持を確認。git diff --check成功。
- 変更: SpineAnimationAutomation.swift、SpineAutomationTests.swift、README.md、docs/SPINE_AUTOMATION.md、AGENTS.md、PROGRESS.md。前作業の変更を保持。
- 生成: ./scripts/build-app.sh成功（/tmp/my-movie-spine-remove-build.log）。最新dist/MV Studio.app生成済み、codesign --verify --deep --strict成功。
- 実行中処理・未解決障害なし。次: 最新アプリを再起動し、Spineのレーン削除を利用する。

# 単色背景と雪の併用時の色変更修正（完了）

- 最終更新: 2026-11-14 JST。要件: 色欄だけ変化しプレビューに反映されず、再選択で元に戻る現象を修正。雪併用を含めて調査する。
- 再現: 実NSColorPanel.colorの変更で色欄は赤、モデルは黒のまま。再選択すると黒へ戻る（/tmp/my-movie-color-repro.log）。雪ありで再現。
- 原因: ImageEffectsEditorのNSColorWell.isContinuous=falseでパネルの色変更がモデルへ通知されない。単色背景と粒子の両色欄を連続通知へ修正。
- 修正確認: 同じ再現テストが成功（/tmp/my-movie-color-fixed.log）。
- 整理: 単色背景と粒子の色欄設定を共通ループへ集約し、通知設定の差異を防止。
- 検証: 全103テスト、1件スキップ・失敗0（/tmp/my-movie-color-full-tests.log）。NSColorPanel経由の赤変更、別クリップ選択、戻って青へ変更、onChange通知、雪設定保持、JSON復元を確認。
- 変更: ImageEffectsEditor.swift、EmptyClipTests.swift、AGENTS.md、PROGRESS.md。前作業の変更を保持。
- 生成: ./scripts/build-app.sh成功（/tmp/my-movie-color-fix-build.log）。最新dist/MV Studio.app生成済み。署名検証（codesign --verify --deep --strict）・git diff --check成功。
- 未解決障害・実行中処理なし。手動での実プロジェクト操作は未実施。実NSColorPanel通知は統合テストで再現・解消確認。
- 次: 最新appを再起動し、雪併用クリップで単色背景の色変更を利用する。

# 単色背景の追加（完了）

- 最終更新: 2026-11-14 JST。要件: 色指定で塗りつぶす追加演出「単色背景」、空クリップに初期割当。
- 方針: クリップの背面を映像全体に単色で塗り、画像と粒子を重ねる。既存の不透明度・保存・Undo/Redoに接続。初期色は黒。
- 実装済み: SolidBackgroundモデル、演出追加/有効/削除/色選択、空クリップの初期割当、Metal共通描画。
- 整理: 既存の線形sRGB変換を共有し、両色欄の終了処理を共通化。背景色を描画キャッシュキーへ追加。
- 検証: 全102テスト、1件スキップ・失敗0（/tmp/my-movie-solid-full-tests.log）。単色背景のUI追加・色変更・保存・不正色拒否・空クリップ初期値、全面のRGB画素・変形済み素材との重ね合わせ・無効/削除/不透明度・キャッシュ更新を確認。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、MetalSceneRenderer.swift、VisualTrack.swift、EmptyClipTests.swift、ImageEffectsTests.swift、docs/IMAGE_EFFECTS.md、docs/IMAGE_TIMELINE.md、AGENTS.md、PROGRESS.md（前作業を保持）。
- 生成: ./scripts/build-app.sh成功（/tmp/my-movie-solid-build.log）。最新dist/MV Studio.app生成、codesign --verify --deep --strict・git diff --check成功。
- 未解決障害・実行中処理なし。実アプリの手動操作は未実施（AppKit・Metalの統合テストで検証）。
- 次: 最新appを再起動。追加演出から「単色背景」を選び色を指定する。新規空クリップには黒で自動割当される。

# 空の画像クリップ作成（完了）

- 最終更新: 2026-11-14 JST。要件: オートメーションレーンの空白右クリックで画像未設定のクリップを作成し、後で画像を設定可能にする。
- 方針: 素材IDを任意とし、未設定stillのみ許可。既存の配置検証・保存・履歴を共有。コピーと描画・出力も対応する。
- 実装済み: nil素材IDのstill、空白メニュー、透明描画・素材検証、画像設定、コピー。関連21テスト成功（/tmp/my-movie-empty-tests.log）。
- 整理: 透明画像の共有キャッシュ化、メニューの強制unwrap除去、描画キャッシュIDの計算を集約。
- 検証: アクセス可能な環境で全101テスト実行、1件スキップ・失敗0（/tmp/my-movie-empty-full-tests-unrestricted.log）。新規4件で作成メニュー・再生位置維持・保存復元・透明描画/出力検証・コピー・非同期画像設定とカーブ保持を確認。制限環境の失敗はクリップボード/エンコーダ等へのアクセス制限による。
- 変更ファイル: VisualTrack/VisualEditor/TimelineView、ClipClipboard/PlacementEditor、ImageAssetStore/MetalSceneRenderer/VisualAssetLoader/SpinePoseProvider、EmptyClipTests、docs/IMAGE_TIMELINE.md、AGENTS.md、PROGRESS.md。
- 生成: ./scripts/build-app.sh成功（/tmp/my-movie-empty-build-unrestricted.log）。最新dist/MV Studio.appを生成。制限環境のdsymutil拒否は制限外の実行で解消。codesign --verify --deep --strict、git diff --check成功。
- 未解決障害・実行中処理なし。実アプリでの手動操作は未実施（AppKitイベント統合テストで確認）。
- 次: 最新appを再起動し、画像・演出の空白右クリック→「空のクリップを作成」。後で「素材を変更…」から画像を設定する。

# Spineアニメーション・オートメーション（完了）

- 最終更新: 2026-11-14 JST。要件: 名前への縦スナップ/固定hold切替、左欄右クリックのA/Bブレンド、single既定。ユーザー確定: クリップ共通時計を継続し、切替で再開始しない。
- 実装: NumericCurve共通補間、専用名キー/再生mode、Cローカルポーズ混合、SpineTimelineLane、右クリック/インスペクター、version9、履歴/トリム/コピー/出力へ接続。
- 整理: 数値補間と種別別laneを分離、最短回転/未キー項目を明示。名前順へ依存しない保存、隠れたキーのDelete抑制、レーン表示位置と数値入力履歴を整理。新規ファイルの書式を統一。
- 検証: 全97テスト成功（/tmp/my-movie-spine-automation-full-tests.log）。専用7件で共通時計・0/50/100%・角度・シーク・負時刻キー・保存/履歴/複製ID・lane操作・固定混合復帰を確認。MP4試験に切替とブレンドを組み込み全31PTS/画素比較成功。提供Spineモデルの既存試験も成功。
- 表示確認: /tmp/my-movie-spine-selection-lane.png、/tmp/my-movie-spine-blend-lane.pngを目視確認。
- 変更: NumericCurve/SpineAnimationAutomation/SpineTimelineLane/SpineAutomationTests/SpineTestFixtures新規、ImageAnimation/SpinePlayback/SpineBridge/Provider、TimelineView/Heights、VisualEditor/Track、保存/コピー、関連テスト・文書。前作業の変更を保持。
- 生成: ./scripts/build-app.sh成功（/tmp/my-movie-spine-automation-release.log）。最新dist/MV Studio.app生成済み。codesign --verify --deep --strict、Spineライセンス同梱一致、git diff --check・文書ローカルリンク検査成功。
- 未対応: 物理ON、切替時の再開始、deform/制約等の混合。障害なし。
- 実行中処理なし。実アプリの手動操作は未実施（UI操作/描画は統合テストで確認）。
- 次: 最新アプリを再起動し、Spine選択→「オートメーションを作成」。左欄右クリックからブレンドを選ぶ。

# Spineアニメーション・オートメーション設計（設計完了・未実装）

- 最終更新: 2026-11-14 JST。要件: 名前付き水平線へスナップ/常時ホールドの選択レーン、左欄右クリックで2アニメーションのブレンド、上下端に名前指定、既定singleの仕様検討。今回は設計のみ。
- 確認: 現行SpinePlayback/SpinePoseProvider、ImageCurve/補間、TimelineViewの共通左欄・右クリック、固定4.3ランタイムと公式資料を照合。
- 完了: docs/SPINE_AUTOMATION.mdへレーン表示、離散名キー、連続混合率、時間、ポーズ混合、未キー項目、モード変換/固定ブレンド、保存version9案、履歴/トリム/素材置換/出力/受入条件を記録。
- 判断: 提示UIは成立。必須の縦スナップと時間スナップを区別。同レイヤーの異素材は選択clipの名前を表示。共通時計継続、独立ポーズ混合、情報を失う変換時の扱いは追加提案として明示。
- 整理・検証: 離散名をImageParameterの番号へ混ぜず、共通数値カーブの責務抽出と専用laneを提案。文書リンク/見出し/仕様整合とgit diff --checkを確認。文書のみでテスト・アプリ再生成なし。
- 変更: 新規docs/SPINE_AUTOMATION.md、docs/SPINE_TIMELINE.md、README.md、AGENTS.md、PROGRESS.md。前作業のコード・文書変更を保持。
- 未確定: 共通時計継続はユーザー未指定の提案。実装時にローカルposeの0/50/100%・角度・未キー項目を試作検証する。実行中処理なし。
- 次: 仕様への意見を反映。実装依頼時は離散選択の型/評価/レーンから実装する。

# Spine初期実装（完了）

- 最終更新: 2026-11-14 JST。目的: SPINE_PHASE1.md A〜Dの実装。atlas・移動/回転・凸/凹マスク、3段配置・保存/履歴・MP4接続。
- 実装済み: 公式4.3（405f43295b5832e86d9df3a80beb6bc9df772312）の同梱/C境界、PNG/atlas、weighted mesh/clip、Metal、UI、version8、主音声同期、MP4、再読込・出力中の素材固定。
- 整理済み: 保存モデル/ランタイム所有/Metalを分離、シェーダー読込共有、旧互換decode削除、bounds計算の重複を解消、取消をファイル読込/PNG変換へ伝播。前作業の文書変更を保持。
- 検証: 全90テスト成功（/tmp/my-movie-spine-full-tests.log）。提供モデルの開眼/瞬き/首のマスクと合成を目視確認。Spine3段1080p測定はCPU最大約16ms/GPU最大約6ms（9時刻、連続性能保証ではない）。
- 描画画像: /tmp/my-movie-spine-open.png、/tmp/my-movie-spine-blink.png、/tmp/my-movie-spine-composite.png。
- 変更: 新規SpineBridge/ThirdParty/SpineAsset/SpinePoseProvider/SpineMetalRenderer/SceneShaders/SpineTests、既存モデル・素材UI・描画・出力経路・保存/コピー・関連文書・build-app.sh。
- 生成: ./scripts/build-app.sh成功（/tmp/my-movie-spine-release.log）、最新dist/MV Studio.app生成済み。codesign --verify --deep --strict、Spineライセンス同梱一致、git diff --check成功。公式ランタイムsrc/includeが取得元と一致することも確認。
- 未確定: Spine Editor参照画像との厳密比較と他機種性能。物理ON・特殊blend・複数skin・.skelは初期範囲外。
- 実行中処理・未解決障害なし。手動の実アプリ操作は未実施（UIは統合テストで検証）。
- 次: 最新アプリを再起動し、「画像・演出」→「＋素材を配置…」でJSON、必要に応じてatlasを選択する。

# Spine初期実装目標の設計（完了・未実装）

- 最終更新: 2026-11-14 JST。要件: atlas化テクスチャ、単純な移動/回転、凸形/凹形マスクを最初の目標として設計。今回は文書のみ。
- 調査: 提供JSONは4.3.26、15 bones/66 slots、region32/weighted mesh9/clipping25。目の24マスクはweighted・convex指定、首はunweighted9頂点で凹形。atlasは1701×1776・PMA・90度回転/trimあり。原本は変更・コピーしていない。
- 完了: docs/SPINE_PHASE1.mdへ対象/後段、実データ構造、公式runtime→clip済みpacket→Metalの責務、atlas復元、任意時刻、end slot、段階A〜Dと受入条件を記録。
- 整理: 全体設計の初期順序/ゲートを整合。物理ON・全blendは初期検証の前提から除外。weighted mesh/clipはサンプル再現に必要なため初期対象。
- 変更: docs/SPINE_PHASE1.md（新規）、docs/SPINE_TIMELINE.md、docs/ARCHITECTURE.md、README.md、AGENTS.md、PROGRESS.md。前作業の設計変更は保持。
- 検証: regionのatlas参照、end slot順序、weighted33件の配列/ボーンindex/weight合計、mesh index、首の凹形を静的確認。整数相当値がJSONで浮動表記のため検査は数値として検証。文書のローカルリンクとgit diff --check成功。
- 未検証: 公式runtimeでの実読込/描画・参照画像との一致・性能。固定commitは実装時に確定。文書のみのためテスト/アプリ再生成なし。実行中処理なし。
- 次: 実装依頼時にA（runtime固定/C境界/atlas・region・weighted mesh静止表示）から開始し、B移動/回転→Cマスクを合格後、D本体へ接続する。

# Spine設計の再点検・詳細化（完了・未実装）

- 最終更新: 2026-11-14 JST。要件: 組み込み設計の完成度を確認し、不足する詳細を詰める。コード実装は対象外。
- 確認: AGENTS.md・既存進捗・設計、VisualTrack/VisualRenderLayer/Package.swiftと公式4.3のspine-cpp/API資料を照合。
- 完了: SPINE_TIMELINE.md 12節へ種別付きデータ/C境界/所有、固定刻み・終端保持、非同期状態/待機中の再生意図、固定原点、色と発光の検証、予算、revision、統合前ゲートを追記。
- 整理: 終端保持でsourceInをDへ丸める矛盾を解消。物理時間とポーズ参照時刻を分離。実装済み仕様と設計案、試作が必要な事項を明示。
- 変更: docs/SPINE_TIMELINE.md、AGENTS.md、PROGRESS.md。
- 検証: 文書内の時間規則・型・所有/取消の整合を確認。git diff --check成功。文書のみのためテストとアプリ生成は対象外。
- 未確定: 完全commit SHA、blend/tint式とCore Imageの発光保持、物理再現性・性能の実測はG1〜G4で確定する。実行中処理なし。
- 次: 実装依頼時に公式ソースを固定し、機能別サンプルでG1〜G4を検証。その後に物理OFFから本体を縦接続する。

# Spine組み込み設計（完了・未実装）

- 最終更新: 2026-11-13 JST。要件: 通常のSpine公式ランタイムで実現可能な再生機能の設計。コード実装は対象外。
- 完了: docs/SPINE_TIMELINE.mdに4.3固定/C境界、入力依存/バージョン検証、既存3段、単一アニメーション/スキン/ループ/速度/トリム、Metal描画、物理OFFとONの固定刻み再計算、保存version 8案、履歴/素材置換/コピー、MP4、実装順/検証条件を記録。
- 整理: 動画の速度変更による尺変更とSpineの配置長維持を区別。ループsourceInを未折返しで保持し物理位相の欠落を防ぐ。基準矩形と動的描画bounds、内部ブレンドと下段合成を分離。
- 変更: docs/SPINE_TIMELINE.md、docs/ARCHITECTURE.md、README.md、AGENTS.md、PROGRESS.md。既存の動画速度関連の変更は保持。
- 検証: 既存モデル/フレーム取得/描画/速度仕様と公式4.3資料を照合。文書のリンク存在とgit diff --checkを確認。文書のみのためテスト・app再生成は対象外。
- 未解決: ランタイム固定コミット、Metal色/alphaの実測、物理ON性能は実装時の小規模検証で確定する。実行中処理なし。
- 次: 実装依頼があれば公式サンプルでC境界・透過描画・任意時刻評価を検証し、物理OFFの読込からMP4までを接続する。

# 再生速度変更の即時反映調査（完了）

- 最終更新: 2026-11-13 JST。要件: 再読込まで速度が反映されない疑いの調査・修正。
- 調査: PreviewKeyは速度を含むクリップ全体を比較し、デコーダーは要求ごとにsourceTimeを評価する。実アプリの速度編集からフレーム更新まで統合検証する。
- 判明: ユーザーは選んだ倍率が元に戻ると回答。素材尺全体を配置した動画に倍速を設定すると、配置長維持の旧仕様では素材終端超過となり拒否される。再読込なしの正常な変更は統合テスト成功。
- 方針変更: 素材の使用区間を維持し速度変更で配置長を旧速度/新速度倍にする。素材尺全体の動画でも倍速を選択可能にする。隣接/曲末超過・1フレーム未満は既存検証で拒否。
- 実装: 速度編集時に終了を開始＋配置長×旧速度/新速度へ変更。成功時に終了欄も同期し、数値入力/ドラッグ/メニューを既存の確定・保存・Undo経路で共有。
- 整理: キャッシュ無効化の追加は不要と確認。速度を含むPreviewKeyと既存のsourceTime評価を維持し、問題のある配置長固定だけを修正。手動キー/演出は曲時間のまま、隣接クリップは動かさない。
- 検証: 全84テスト成功（/tmp/my_movie-speed-refresh-final-tests.log）。動画全体の倍速、直接入力/右クリック/再生中/Undoの即時反映、変更後の保存内容、低速化の同段衝突/曲末超過拒否を確認。
- 生成: ./scripts/build-app.sh成功（/tmp/my_movie-speed-refresh-build.log）。最新dist/MV Studio.app生成済み。署名検証・git diff --check成功。
- 変更: VisualEditor.swift、VideoTimelineTests.swift、README.md、docs/VIDEO_TIMELINE.md、AGENTS.md、PROGRESS.md。
- 実行中処理・未解決障害なし。実素材の手動操作は未実施。次: 最新アプリを再起動して速度を変更する。プロジェクト再読込は不要。

# 再生速度の右クリック倍率（完了）

- 最終更新: 2026-11-13 JST。要件: x0.25/x0.5/x1.0/x2.0/x4.0/x8.0/x16.0を右クリックから選択。
- 方針: 共通数値欄のメニューフックを追加し、既存の速度確定経路を利用。速度上限と関連文書を16倍に統一。
- 実装・整理: DragValueFieldにメニューフックを追加し、VisualEditorで倍率メニュー・現在値チェック・共通速度確定を実装。速度上限/検証/文書を16倍へ統一。既存の編集中右クリック転送を再利用。
- 検証: 関連9テスト成功（/tmp/my_movie-speed-menu-test.log）。全7項目、選択反映、16倍、素材尺超過拒否、コピーを検証。
- 生成: ./scripts/build-app.sh成功（/tmp/my_movie-speed-menu-build.log）、最新dist/MV Studio.app生成済み。署名検証・git diff --check成功。
- 変更: DragValueField、VisualEditor、VisualTrack、VideoTimelineTests、README、docs/VIDEO_TIMELINE.md、AGENTS、PROGRESS。
- 実行中処理・未解決障害なし。次: 最新アプリを再起動して再生速度欄を右クリック。

# 動画クリップの再生速度（完了）

- 最終更新: 2026-11-13 JST。要件: 動画クリップの再生速度変更。
- 方針: 0.1〜10倍、初期1倍。配置区間を維持し素材超過を拒否。共通数値UI、保存/Undo、トリム、プレビュー/出力へ反映。
- 実装: content.speed、sourceTime/sourceEnd、速度UI、速度考慮の左右トリム・素材確認を接続。保存/履歴/コピー/実デコード/出力テストを追加。
- 整理: 時刻換算をVisualClipへ集約、速度範囲をモデルとノブで共有。既存の確定・履歴経路を再利用。
- 検証: 全84テスト成功（/tmp/my_movie-speed-full-tests.log）。最終ノブ調整後も動画関連7テスト成功（/tmp/my_movie-speed-final-tests.log）。低速/倍速のPTS、保存/Undo/コピー、トリム、素材尺制限、MP4出力を確認。
- 生成: 制限環境のdsymutil拒否後、制限外で./scripts/build-app.sh成功（/tmp/my_movie-speed-build-final.log）。最新dist/MV Studio.appを生成、署名検証・git diff --check成功。
- 変更: VisualTrack、ImageAnimation、VideoFrameProvider、VisualAssetLoader、VisualEditor、VideoTimelineTests、VideoExportTests、README、docs/VIDEO_TIMELINE.md、AGENTS、PROGRESS。
- 未解決障害・実行中処理なし。実素材での手動操作は未実施。次: 最新アプリを再起動し、動画選択時の「再生速度（倍）」を使用。
- 作業開始前のAGENTS/PROGRESSの変更は保持。

# Spine / Live2D再生の比較（調査完了）

- 最終更新: 2026-11-13 JST。目的: MV Studioでイラストを動かす再生機能の選定相談。実装依頼なし。
- 調査: 公式SDK資料・ライセンスを確認。イラストの表情/髪/呼吸を主用途とする場合はLive2D、全身の定型モーションを主用途とする場合はSpineを推奨する条件付き判断。
- 制約: Live2Dはユーザーがモデルを追加する公開アプリが拡張性アプリケーションに該当する可能性があり、公開前の審査・契約条件確認が必要。技術面では任意時刻のシークと物理演算の再現性を試作で確認する。
- 変更: PROGRESS.md、AGENTS.mdに調査結果を記録。コード変更・ビルドなし。実行中処理なし。
- 次: 実際に使うモデル形式・用途を決め、選んだSDKで透過描画/シーク/動画出力の小規模検証を行う。SDK採用は未確定。

# 音楽同期オートメーション（完了）

- 最終更新: 2026-11-13 JST。要件: docs/AUDIO_AUTOMATION.mdの項目別同期・帯域指定・音符分母1〜16を実装。
- 実装: VisualClipの項目別AudioModulation、加算/相対合成と戻り時間、曲時刻基準の拍評価、全/低/中/高/カスタムHzの独立トランジェント検出を追加。拡大率専用の旧モデル/UIは削除し、version 7へ更新。
- UI: 数値欄右クリックで同期の追加/編集/削除。DragValueFieldによる数値編集・取消・中ボタン初期化。同期だけのレーン・手動線/合成線/発火目盛り、保存/Undo/Redo/複製/演出削除/発生源番号変更へ接続。
- 解析: TransientAnalysisService actorによる要求共有、実効帯域の正規化、16範囲/32MiB LRU、待機取消と非使用解析停止、世代照合。出力前に必要な帯域を解析し結果を固定する。
- 整理: ParameterEvaluatorへ変形/演出/合成グラフを集約。帯域時刻列は二分探索。表示範囲は手動キーの有無に応じ一意に保持。合成線クリックはキー生成と区別し、グラフ選択でキー選択を消さない。
- 変更: 新規AudioModulation.swift、AudioModulationEditor.swift、AudioModulationTests.swift。App.swift、AudioAnalyzer.swift、Scene.swift、TransientDetector.swift、VisualTrack.swift、ImageAnimation.swift、EffectAutomation.swift、VisualEditor.swift、ImageEffectsEditor.swift、DragValueField.swift、TimelineView.swift、MetalSceneRenderer.swift、VideoExporter.swift、ProjectFile.swiftと関連テスト/README/設計/AGENTSを更新。作業開始前の未コミット変更は保持。
- 最終検証: 全82テスト成功（/tmp/my_movie-audio-complete-tests.log）。拍/帯域/数値UI/取消/非同期解析/保存/履歴/配置/Metal描画/主音声のみのMP4を検証。音楽同期入りの出力フレームと共通プレビューの比較も成功。最小ウィンドウのレイアウト検証成功。実曲を使った手動操作は未実施。
- 生成: ./scripts/build-app.sh成功（/tmp/my_movie-audio-release.log）。最新dist/MV Studio.app生成済み。codesign --verify --deep --strictとgit diff --check成功。
- 実行中処理・未解決障害なし。次: 最新アプリを再起動し、各項目の右クリックから音楽同期を編集する。旧version 6以前はバックアップして新規作成するUIを利用する。

# 拍同期の1〜16指定（提案作成済み）

- 最終更新: 2026-11-13 JST。要件: 4分音符を基準に1〜16分音符を指定可能にする仕様の検討。
- 解釈: 分母Nを1〜16の全整数から選択する案。4分音符=1拍、発火間隔240/(BPM×N)秒。実装は対象外。
- 完了: docs/AUDIO_AUTOMATION.mdの5択を1〜16整数指定へ更新。整数数値欄・5択ショートカット・表示例、beatNoteDenominator保存、共通原点、戻り時間超過、フレーム間ピーク、検証計画を記録。
- 整理: 非標準分母の意味を全音符長の1/Nと明示し、1拍3分割との混同を回避。スナップ選択と音符換算の責務を分離。
- 変更: docs/AUDIO_AUTOMATION.md、AGENTS.md、PROGRESS.md。既存変更は保持。
- 検証: 周期表と計算式・既存案の整合性、git diff --checkを確認。文書のみでアプリ再生成・コードテストは不要。
- 実行中処理・障害なし。次: ユーザーの設計レビュー後、実装依頼があれば具体化する。

# トランジェントの帯域指定（提案作成済み）

- 最終更新: 2026-11-13 JST。要件: トランジェントによる自動アニメで帯域を指定できる仕様・設計。実装は対象外。
- 調査: 現行は180/2400Hzを境にした3帯域の発火を1本の時刻列へ統合し、全帯域共通65msの抑制を適用している。事後に帯域を選別できない。
- 完了: docs/AUDIO_AUTOMATION.mdに全帯域/低域/中域/高域/カスタムHz、項目別設定、独立検出、非同期共有解析、低サンプルレート、保存/Undo、出力前解析と検証計画を追記。帯域指定を将来拡張から初期仕様案へ移した。
- 設計整理: 全帯域の和集合と共通65ms抑制を区別し、解析中に古い帯域を代用しないこと、ドラッグ確定時だけ新規解析することを明示。
- 変更: docs/AUDIO_AUTOMATION.md、AGENTS.md、PROGRESS.md。既存変更は保持。
- 検証: 現行検出処理との照合、設計内の参照・整合性とgit diff --checkを確認。文書のみでテスト・アプリ再生成は不要。
- 実行中処理・障害なし。次: 設計レビュー後、実装依頼に応じて検出精度・性能を実測する。

# 拍・トランジェントのオートメーション設計（提案作成済み）

- 最終更新: 2026-11-13 JST。要件: オートメーションに拍・トランジェントによる自動アニメを追加する設計。実装は依頼されていない。
- 完了: 既存実装を調査し、docs/AUDIO_AUTOMATION.mdへ項目単位の同期・加算/相対合成・イベント評価・UI・保存・実装順・検証計画を記録。設計整理で手動キーと同期の削除、同期だけのレーン、表示範囲と物理範囲の分離を明示。
- 変更: docs/AUDIO_AUTOMATION.md、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。既存の未コミット変更は保持。
- 検証: 文書の参照と既存モデル・評価処理との整合性を確認。文書のみのためテスト・アプリ再生成は対象外。実行中処理なし。
- 次: ユーザーの設計レビュー後、実装依頼があれば具体化する。提案仕様は未実装。

# 色調補正演出（完了）

- 最終更新: 2026-11-13 JST。要件: 色相・明度・彩度を追加。
- 方針: 色相−180〜180°、明度−100〜100%、彩度0〜200%（初期0°/0%/100%）。画像・動画の素材にブラー/ブルーム前に適用し、共通数値UI・オートメーション・保存・Undoへ統合。
- 状態: モデル・共通演出UI・3項目の自動化・描画キャッシュ/フィルターを実装。整理フェーズで既存の保存/Undo/カーブ削除経路を再利用し、キャッシュと一時テクスチャの共有を確認。保存/範囲/補間・GPUピクセル比較テストを追加。
- 検証: GPU描画を含む関連24テスト成功（/tmp/my_movie-color-test-final.log）。制限環境のGPU不可・dsymutil拒否は権限のある環境で解消。./scripts/build-app.sh成功（/tmp/my_movie-color-build-final.log）、最新dist/MV Studio.app生成。署名検証・git diff --check成功。
- 変更: ImageEffects.swift、ImageAnimation.swift、EffectAutomation.swift、ImageEffectsEditor.swift、MetalSceneRenderer.swift、ImageEffectsTests.swift、docs/IMAGE_EFFECTS.md、README.md、AGENTS.md、PROGRESS.md。既存・別作業の変更を保持。
- 実行中処理・障害なし。実素材の手動操作とMP4通し出力は未検証。次: 最新アプリを再起動し追加演出から色調補正を追加する。

# 画像の基本不透明度（完了）

- 最終更新: 2026-11-13 JST。要件: 画像パラメーターの基本値へ不透明度を追加。
- 方針: 0〜100%（初期100%）、共通DragValueFieldとオートメーション/保存/Undoへ統合。共通Metal合成で画像・ブルーム・粒子へ適用し、プレビューと出力で共有する。
- 実装・整理: ImageParameter.opacityとvalueRangeを追加。演出と基本不透明度の範囲制限を共通化し、UI行/ノブ/オートメーション、Metalのpremultiplied画像/粒子合成へ接続。README/設計/AGENTS更新。
- 検証: UI/補間/保存/範囲と半透明合成・0%時の画像/粒子非表示のテストを追加。関連26件で色管理後の赤を固定RGBと比べたテストだけ失敗したため、下段だけの実描画結果との比較へ修正。最終コードを再検証する。
- 最終検証: 関連26テスト成功（/tmp/my_movie-opacity-final-test.log）。0%/半透明/自動化/保存/Undo/最小ウィンドウ配置を確認。./scripts/build-app.sh成功（/tmp/my_movie-opacity-build.log）、最新dist/MV Studio.app生成済み。署名検証・git diff --check成功。
- 変更: ImageAnimation.swift、VisualEditor.swift、MetalSceneRenderer.swift、Shaders/Scene.metal、ImageAnimationTests.swift、ImageEffectsTests.swift、README.md、docs/IMAGE_ANIMATION.md、docs/IMAGE_TIMELINE.md、AGENTS.md、PROGRESS.md。
- 実行中処理・障害なし。実素材の手動操作とMP4通し出力は未検証。次: 最新アプリを再起動し、基本パラメーターの不透明度を編集する。

# 均一なパルス波（完了）

- 最終更新: 2026-11-13 JST。要件: 添付のように周期と幅が均一なパルスにする。
- 方針: 高低の幅を50%ずつに固定し、区間に整数周期を配置する。中央○は周期数1〜20を変更し、最初/最後の区間も同じ幅とする。波形と描画と保存を揃える。
- 実装・整理: pulseCyclesへ保存を統一し、50%デューティと整数周期の共通評価・切替描画へ整理。幅/周期を秒で表示。不要な終端ジャンプ処理と可変デューティの旧フィールドを削除。README/設計/AGENTSを更新。
- 検証: ImageAnimationTests 12件成功（/tmp/my_movie-uniform-pulse-test.log）。1〜20周期すべてで高低の幅・端の幅・値・描画切替を検証し、保存/ハンドル/取消も確認。/tmp/my_movie-pulse-repeat.pngで均一な反復波形を目視確認。
- 最終検証: 関連23テスト成功（/tmp/my_movie-uniform-pulse-final-test.log）。./scripts/build-app.sh成功（/tmp/my_movie-uniform-pulse-build.log）。最新dist/MV Studio.app生成済み、署名検証・git diff --check成功。
- 変更: ImageAnimation.swift、ImageAnimationTests.swift、README.md、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。別作業のシェイクなど既存変更は保持。
- 実行中処理・障害なし。実素材での手動操作とMP4通し出力は未検証。次: 最新アプリを再起動し、パルスの中央○で均一な波の数を調整する。

# シェイク演出（完了）

- 最終更新: 2026-11-13 JST。要件: X/Yの揺れ強度と両方に乗算する総合強度を追加。
- 実装: X/Yは1080p基準0〜500px（初期20px）、総合は0〜200%（初期100%）。共通演出UI、DragValueField、3項目のオートメーション、保存/Undo経路、画像・動画の共通Metal変形へ統合。左トリムで位相を維持する。
- 整理: 演出評価をフレームごとに1回へ集約し、既存の数値編集・カーブ削除・保存経路を再利用。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、ImageAnimation.swift、EffectAutomation.swift、MetalSceneRenderer.swift、ImageEffectsTests.swift、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。既存の未コミット変更は保持。
- 検証: 関連20テスト成功（/tmp/my_movie-shake-test-final.log）。乗算、0/無効、保存復元、トリム位相、オートメーション、範囲検証と既存Metal描画を確認。制限環境のGPU不可・dsymutil失敗は権限のある環境で再実行して解消。
- 生成: ./scripts/build-app.sh成功（/tmp/my_movie-shake-build-final.log）。最新dist/MV Studio.app生成済み。
- 実行中処理・障害なし。実素材での手動操作とシェイクを含むMP4通し出力は未検証。次: 最新アプリを再起動し「追加演出」からシェイクを追加する。

# パルス幅・周期の連動（完了）

- 最終更新: 2026-11-13 JST。要件: パルスで幅と周期の両方が変わるようにする。
- 方針: 中央○の上下で幅と周期を連動させる。上で広く/長く、下で狭く/短くする。幅50%時は区間内1周期とし、短い周期では矩形波を繰り返す。波形評価/描画/表示/保存を同じ幅設定から評価する。
- 実装・整理: 幅から周期を評価し矩形波を反復する共通処理、全周期の切替サンプル、幅と周期の同時表示を追加。切替一覧を評価・描画で使い、ラベル幅を文字列から計測する構造へ整理。Swiftの型推論が時間制限となった式は明示的なループへ整理して解消。
- 検証: ImageAnimationTests 12件成功（/tmp/my_movie-pulse-period-test.log）。幅/周期の上下変化、複数パルス、切替境界、保存、仮変更/確定/取消を確認。/tmp/my_movie-pulse-repeat.pngで反復波形と幅/周期ラベルを目視確認。
- 最終検証: 関連22テスト成功（/tmp/my_movie-pulse-period-final-test.log）。./scripts/build-app.sh成功（/tmp/my_movie-pulse-period-build.log）。最新dist/MV Studio.app生成済み、署名検証・git diff --check成功。
- 変更: ImageAnimation.swift、TimelineView.swift、ImageAnimationTests.swift、README.md、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。
- 実行中処理・障害なし。実素材の手動操作とMP4通し出力は未検証。次: 最新アプリを再起動し、パルスの中央○を上下ドラッグして幅/周期の連動を確認する。

# パルス・ウェーブ補間（完了）

- 最終更新: 2026-11-12 JST。要件: パルス波/サイン波を追加し、中央○の上下でパルス幅/周期を調整する。流入区間への適用を維持する。
- 方針: 波形とハンドルの値変換・描画サンプルを共通ImageCurveへ集約。端点の値の間を往復し、パルスは区間中央の矩形波（幅既定50%）、ウェーブは区間長に対する周期（既定1周期）を調整。制御点時刻では指定値を優先する。
- 実装・整理: ImageInterpolationへpulse/wave、キーへ幅・周期の保存値を追加。波形評価/ハンドル変換/ラベル/矩形波の段差とサイン波の描画サンプルをImageCurveへ集約。ハンドル編集メソッド名をadjustMidpointへ整理。範囲検証を追加し、表示ラベルと○の重なりを解消。
- 検証: ImageAnimationTests 12件成功（/tmp/my_movie-wave-test.log）。波形値、幅/周期変更、保存、範囲、段差の描画、仮変更/取消/1回確定/端点と再生位置維持を確認。PNG /tmp/my_movie-pulse.png、wave.pngで波形を目視確認。最終整理後も関連22テスト成功（/tmp/my_movie-wave-final-test.log）。
- 生成: ./scripts/build-app.sh成功（/tmp/my_movie-wave-build.log）。最新dist/MV Studio.app生成済み、署名検証・git diff --check成功。
- 変更: ImageAnimation.swift、TimelineView.swift、ImageAnimationTests.swift、README.md、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。
- 実行中処理・障害なし。実素材での手動操作と新波形を含むMP4通し出力は未検証。次: 最新アプリを再起動し、制御点の右クリックからパルス/ウェーブを選び、中央○を上下へ動かす。

# 制御点の補間メニュー（完了）

- 最終更新: 2026-11-12 JST。要件: 制御点の右クリックから削除/シングル曲線（既定）/スムーズ（easeInOut）/ホールドを選択し、直前の点から対象点までに適用する。
- 方針: 各キーが流入区間の補間種別を所有。共通補間と描画（ホールドの垂直接続）、メニュー・保存・Undoを揃える。中央○の調整量はシングル/スムーズで保持し、ホールドでは○を非表示。
- 実装・整理: ImageInterpolationとキーの流入補間種別、共通評価/plotSamples、右クリックの選択・チェック・確定を追加。制御点のメニュー削除とDeleteを同じ編集経路へ統合。描画サンプルの生成をモデルへ集約。README/設計/AGENTS更新。
- 検証: ImageAnimationTests 10件成功（/tmp/my_movie-interpolation-test.log）。補間式、区間の向き、端点の傾き、ホールド境界/描画サンプル、保存、トリム、メニュー各項目/チェック/削除/シーク維持を確認。/tmp/my_movie-interpolation-smooth.png、hold.pngでS字と段差の描画を目視確認。
- 最終検証: 関連20テスト成功（/tmp/my_movie-interpolation-final-test.log）。./scripts/build-app.sh成功（/tmp/my_movie-interpolation-build.log）。最新dist/MV Studio.app生成済み、署名検証・git diff --check成功。
- 変更ファイル: ImageAnimation.swift、TimelineView.swift、ImageAnimationTests.swift、README.md、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。
- 未解決の障害・実行中処理なし。実素材での手動右クリックと各補間を含むMP4の通し出力は未検証。次: 最新アプリを再起動し、制御点の右クリックから補間を選ぶ。

# カーブの中央ハンドル（完了）

- 最終更新: 2026-11-12 JST。要件: 制御点の中間に○を配置し、上下ドラッグで区間のカーブを曲げる。
- 方針: 隣接キーの区間ごとに中央ハンドルと曲がり量を持たせ、共通評価・保存・描画・取消・Undoへ接続。既存キーの時刻/値は保持する。
- 実装・整理: ImageKeyframe.midpointOffsetと共通ImageCurve評価を追加。○の描画/最近傍判定/上下ドラッグを既存の仮反映・確定・取消へ統合し、ハイライトはレーン描画の前に1回判定する構造へ整理。README/設計/AGENTS更新。
- 検証: ImageAnimationTests 8件成功（/tmp/my_movie-curve-handles-test.log）。上下の補間、端点保持、保存、左トリム、基準値移動、実AppKitイベントの上下ドラッグ/最終mouseUp/1回確定/取消/再生位置維持を確認。PNG /tmp/my_movie-curve-handles-preview.pngで中央の○と上向きカーブを目視確認。
- 最終検証: 補間・演出・Undoの関連18テスト成功（/tmp/my_movie-curve-handles-final-test.log）。./scripts/build-app.sh成功（/tmp/my_movie-curve-handles-build.log）、最新dist/MV Studio.app生成済み。署名検証・git diff --check成功。
- 変更ファイル: ImageAnimation.swift、TimelineView.swift、ImageAnimationTests.swift、README.md、docs/IMAGE_ANIMATION.md、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。
- 未解決の障害・実行中処理なし。実素材での手動操作と曲がりを含むMP4の通し出力は未検証。次: 最新アプリを再起動し、オートメーションの隣接点の中央○を上下ドラッグする。

# 演出のオートメーション（完了）

- 最終更新: 2026-11-12 JST。要件: 演出にもオートメーションを指定可能にする。
- 実装: 全演出の数値と各発生源X/Yを共通ImageParameter/ImageCurveへ統合。右クリック作成/削除、青丸、レーン編集、保存・Undo・トリム、プレビュー/出力へ接続。演出削除はカーブ削除、発生源削除は残るレーンの番号変更。基準値移動は有効範囲で制限し、個数の固定値復元は整数化。
- 整理: EffectAutomation.swiftへ演出の名称・範囲・既定値・読書き・時刻評価を集約し、共通の編集/描画経路を再利用。
- 変更: ImageAnimation、EffectAutomation（新規）、ImageEffectsEditor、VisualEditor、MetalSceneRenderer、ImageAnimationTests、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。
- 検証: 関連16テスト成功（/tmp/my_movie-effect-automation-test-final.log）。補間/保存/トリム/範囲/個数復元/メニュー/復元/既存UndoとMetal描画を確認。制限環境のMetal不可はGPU利用可能な環境で解消。
- アプリ生成: ./scripts/build-app.sh成功（/tmp/my_movie-effect-automation-build.log）。最新dist/MV Studio.app生成済み。署名検証・git diff --check成功。
- 未解決の障害・実行中処理なし。実素材での手動操作とオートメーションを含むMP4の通し出力は未検証。次: 最新アプリを再起動し、クリップ内に再生位置を合わせ、演出の数値欄を右クリックして利用する。

# ノブの方向線を明るくする（完了）

- 最終更新: 2026-11-12 JST。要件: ノブの向きを示す線を明るくする。
- 方針: 方向線を明るい水色（sRGB 0.65 / 0.90 / 1.00）へ変更する。
- 変更: DragValueField.swiftの方向線の色とAGENTS.mdの知見を更新。整理確認で共通描画1箇所の変更に集約できていることを確認。
- 検証: ImageAnimationTests 3件成功（/tmp/my_movie-bright-indicator-test.log）、生成PNGで方向線の色を確認。
- 生成: ./scripts/build-app.sh成功（/tmp/my_movie-bright-indicator-build.log）。最新dist/MV Studio.app生成済み。署名検証とgit diff --check成功。実行中処理・障害なし。次: 最新アプリを再起動する。

# オートメーション表示の丸を拡大（完了）

- 最終更新: 2026-11-12 JST。要件: オートメーションの丸のサイズを2倍にする。
- 方針: 中心位置を保って直径4ptから8ptに拡大。24ptのノブ領域内に収める。
- 変更: DragValueField.swiftの直径と原点を更新し、AGENTS.mdの表示仕様を同期。整理フェーズで共通描画1箇所の修正だけで全項目へ反映されることを確認。
- 検証: ImageAnimationTests 3件成功（/tmp/my_movie-large-badge-test.log）。生成PNGで拡大した丸とノブ領域内の収まりを確認。
- 生成: ./scripts/build-app.sh成功（/tmp/my_movie-large-badge-build.log）。最新dist/MV Studio.app生成済み。署名検証とgit diff --check成功。実行中処理・障害なし。次: 最新アプリを再起動する。

# オートメーション表示の明度調整（完了）

- 最終更新: 2026-11-12 JST。要件: ノブ右上の青い丸を明るくして視認性を高める。
- 方針: システム青を明るい水色（sRGB 0.30 / 0.80 / 1.00）へ変更。位置・大きさと無効時の減光は維持する。
- 変更: DragValueField.swiftの丸の色指定とAGENTS.mdの知見を更新。整理確認で単一の描画箇所のみの変更で十分と判断し、不要な抽象化は追加しない。
- 検証: 既存ImageAnimationTests 3件成功（/tmp/my_movie-bright-badge-test.log）、生成PNGで明るい丸を確認。
- 生成: ./scripts/build-app.sh成功（/tmp/my_movie-bright-badge-build.log）。最新dist/MV Studio.app生成済み。署名検証とgit diff --check成功。実行中処理・障害なし。次: 最新アプリを再起動して表示を確認する。

# 数値欄の右クリックメニュー（完了）

- 最終更新: 2026-11-12 JST。要件: メニューが表示されない報告に対応し、数値部分からも作成・削除を表示する。
- 確認: メニュー判定がノブの24pt内だけに限定され、表示はNSTextField標準イベント処理に依存している。
- 方針: 数値を含む欄全体を対象とし、rightMouseDownで明示表示。数値編集中はStudioWindowからfield editorを迂回して同じ処理へ送る。
- 実装・整理: DragValueFieldの位置制限を欄全体に変更し、rightMouseDownで明示表示。StudioWindowは編集中の欄への転送判定を専用メソッドに集約。VisualEditorのヒント、README、設計文書、AGENTSを更新。
- 検証: 関連10テスト成功（/tmp/my_movie-number-menu-test.log）。ノブ/数値部分のメニュー、数値編集中の転送先、範囲外・無効・未対応欄の抑止、メニューからの作成/削除と既存操作を確認。
- アプリ生成: ./scripts/build-app.sh成功（/tmp/my_movie-number-menu-build.log）。最新dist/MV Studio.app生成済み。codesign --verify --deep --strict、git diff --check成功。
- 実行中処理・障害なし。実際の画面での手動メニュー表示は未検証。次: 最新アプリを再起動し、選択クリップの変形ノブまたは数値を右クリックする。

# ノブのオートメーションメニュー（完了）

- 最終更新: 2026-11-12 JST。要件: ◇ボタン削除、ノブ右クリックでオートメーション作成/削除、存在時は右上に青い丸。
- 方針: 共通ノブにメニュー・状態表示を追加し、変形4項目で既存作成/確定処理へ接続。削除は既存レーン削除と同じく基準値を保持。選択・復元・Undoで状態を再同期する。
- 実装・整理済み: DragValueFieldにノブ領域だけの状態別メニューと青い丸を追加。VisualEditorの◇ボタンと専用ボタン処理を削除し、作成と削除を既存確定経路へ接続。追加キーはグラフへ集約。README、docs/IMAGE_ANIMATION.md、AGENTSを更新。
- 検証: 関連9テスト成功（/tmp/my_movie-automation-menu-test.log）。メニュー作成・削除、基準値保持、復元時の表示、無効時のメニュー抑止、既存ドラッグ/Undo/レイアウトを検証。表示検証を補強し最終実行中。
- 最終検証: 最終コードで関連9テスト成功。作成後の青い丸の描画PNGを確認し、レーン側削除での表示同期も検証。実際のGUIでのメニュー表示操作は未実施。
- アプリ生成: ./scripts/build-app.sh成功（/tmp/my_movie-automation-menu-build.log）。最新dist/MV Studio.app生成済み。codesign --verify --deep --strictとgit diff --check成功。
- 実行中処理・未解決の障害なし。次: 最新アプリを再起動し、変形ノブを右クリックして作成・削除を利用する。

# 丸ノブと上下ドラッグ（完了）

- 最終更新: 2026-11-12 JST。要件: 丸ノブを実装し、上下ドラッグにも反応させる。
- 実装: 共通DragValueFieldにノブと数値を併設。右/上で増加、左/下で減少。開始時に主方向を固定、Shiftで感度1/10。直接入力・中ボタン初期化・Esc・1操作1確定を維持。
- 整理: 描画とfield editorの余白をKnobValueCellへ集約。項目の既知の範囲と初期値をノブ表示に利用。演出ラベルは上置き、歌詞時刻は縦並びへ整理し450ptインスペクターに収める。
- 変更: DragValueField、App、VisualEditor、LyricsEditor、SpectrumEditor、ImageEffectsEditor、DragValueFieldTests、AppLifecycleTests、README、関連設計文書、AGENTS、PROGRESS。
- 検証: 操作・Undo・最小ウィンドウの10テスト成功（/tmp/my_movie-knob-test.log）。描画PNGを確認。初期値表示の最終整理後に再検証する。
- 最終検証: 最終コードで関連10テスト成功（/tmp/my_movie-knob-test.log）。上下・横・微調整・取消・直接入力・初期化・Undoと最小ウィンドウの欄の横幅を検証。描画確認で画像時刻行の開始ラベルの圧縮を見つけ、レイヤー行を分離して解消。
- アプリ生成: ./scripts/build-app.sh成功（/tmp/my_movie-knob-build.log）、最新dist/MV Studio.app生成済み。制限環境のdsymutil失敗は権限を拡張した実行で解消。codesign --verify --deep --strictとgit diff --check成功。
- 未解決の障害・実行中の処理なし。実素材を使った手動操作は未実施。次: 最新アプリを再起動して丸ノブを操作する。

# 丸ノブと上下ドラッグ（実装中）

- 最終更新: 2026-11-12 JST。要件: 丸ノブを実装し、左右に加えて上下ドラッグにも反応させる。
- 方針: 共通DragValueFieldにノブと数値を併設。右/上で増加、左/下で減少。ドラッグ開始時の主方向を固定して斜め操作の感度を安定させる。直接入力・中ボタン初期化・Esc・1操作1確定を保持する。
- 現在: 関連UI・独自の変形値編集経路を確認済み。次: 共通部品実装、レイアウト整理、入力回帰検証、build-app.sh。
- 実行中処理なし。

# パラメーター操作の改善検討（提案済み・未実装）

- 最終更新: 2026-11-12 JST。要件: 数値ドラッグを操作しやすくし、場所を取らない丸ノブを中心に改善方法を検討する。今回は検討依頼であり実装は行わない。
- 確認: DragValueFieldは横移動3ptで開始し、移動距離×項目別stepで更新する。数値入力・中ボタン初期化・取消と確定の共通経路がある。丸ノブへの外観変更だけでは感度・微調整の問題は解消しない。
- 提案: 小型ノブと常時表示の数値欄を横並びにする。円周をなぞる操作は要求せず左右ドラッグを維持し、Shiftで微調整、値の円弧表示と初期値マーカーを付ける。範囲の明確な演出パラメーターを優先し、開始/終了時刻は数値欄を中心に扱う。サイズ・感度は提案で未確定。
- 変更ファイル: PROGRESS.mdのみ。検証: 現実装を読んで既存操作との整合を確認。コード変更なしのためテスト・アプリ再生成は対象外。実行中処理・障害なし。
- 次: 実装依頼があれば共通コントロールの設計を詰め、演出パラメーターで操作感を確認して展開する。

# 動画素材を含むMP4出力（完了）

- 最終更新: 2026-11-11 23:56 JST。要件: 動画を配置したプロジェクトもMP4へ出力する。素材動画の音声は使わず主音声だけを出力する。
- 実装済み: VisualFrameProviderで画像・動画取得と段順を共有し、プレビューと出力は別インスタンス。VideoExporterがn/30秒ごとに全映像フレームを取得・合成して出力。モデルと使用素材の事前検証、デコード中の取消、動画配置時の出力ボタン制限解除に対応。
- 整理: 静止画専用の不要な検証とhasVideoClipsを削除。動画生成テスト素材をVideoTestFixturesへ共通化。既存の一時生成・確定経路を再利用し、失敗・取消時は保存先を保持する。
- 検証: 新規VideoExportTests 2件成功（/tmp/my_movie-video-export-focused.log）。VFR/回転/トリム/3段混在/歌詞/スペクトラム/演出、全61フレームのPTSと合成ピクセル、音声長、素材1kHz音声が混入せず主音声440Hzのみ、取消・素材尺不足・欠損時の保存先保持を確認。
- 判明事項: 8kHz主音声へ高ビットレートAACを直接指定するとエンコード失敗。出力を48kHz AACに統一し、元の音声長を保持して成功。文書・AGENTSへ記録。
- 検証完了: HEVC素材の正常出力も含め全60テスト成功、コンパイル警告なし（/tmp/my_movie-video-export-full.log）。README、docs/VIDEO_TIMELINE.md、docs/ARCHITECTURE.md、AGENTSを更新済み。
- 生成・最終確認: ./scripts/build-app.sh成功（/tmp/my_movie-video-export-build.log）。最新dist/MV Studio.appを生成し、codesign --verify --deep --strictとgit diff --checkが成功。実行中の処理・障害なし。
- 次: 最新アプリで動画を配置し「MP4を書き出す」を利用する。実際の長時間素材を使った手動出力・性能測定は未実施。

# 動画タイムラインの実装（完了）

- 最終更新: 2026-11-11 23:32 JST。要件: docs/VIDEO_TIMELINE.mdに沿って動画配置・映像のみの同期再生を実装する。
- 実装済み: VisualTrack/VisualClip/VisualAssetとversion 6、AVAssetReaderによる動画専用デコードとPTS選択、CVPixelBufferからCIImage/Metal合成、素材開始欄、素材管理・トリム・コピー・履歴、主音声基準の最新要求集約と再生前準備、読込遅延・失敗表示、動画配置時のMP4出力制限。
- 整理済み: 共通モデル・クリップボード・行高さ・編集UIの型と命名をVisualへ統一。VisualRenderLayer/VisualFrameをデコーダーから分離し、ImageAssetStoreは静止画専用。時刻範囲計算、GPU完了までのバッファ保持、停止・シーク取消、Undo/Redo後の出力ボタン更新を確認。README・設計書・AGENTS更新。
- 検証: 制限外で全58テスト成功（/tmp/my_movie-video-test-final.log、23:31実行）。H.264/VFR/回転/HEVC、Metalフレーム更新、素材位置・保存・履歴・コピー、実音声時計での再生準備・連続シーク、3段1080pと既存画像・歌詞・MP4出力を確認。3段デコード中央値2.74ms、p95 6.85ms、逆シーク97ms（短い生成素材・当環境の参考値）。
- 最終調整: テストのGPU待機を非同期化し、Undo/Redo時の出力ボタン更新の回帰テストを追加。最終コードで全58テスト成功、コンパイル警告なし（23:31、/tmp/my_movie-video-test-final.log）。./scripts/build-app.sh成功（/tmp/my_movie-video-app-build.log）。最新dist/MV Studio.appを生成し、codesign --verify --deep --strictとgit diff --checkが成功。
- 未測定: 長時間の実音画偏差、非ゼロ開始PTSの実ファイル、長GOP・4K性能。動画配置ありのMP4出力は対象外。旧version 4/5はバックアップして新規作成する既存UIを使用する。
- 次: 最新アプリを起動し「画像・演出 → ＋素材を配置…」またはドロップから動画を配置する。実行中の処理・障害なし。手動GUI操作と長時間の同期計測は未実施。

# 動画素材のタイムライン配置・同期再生の設計（完了）

- 最終更新: 2026-11-11 JST。要件: 「画像・演出」に動画を配置し、主音声と同期して映像のみ再生するための設計。今回は実装なし。
- docs/VIDEO_TIMELINE.mdに最小範囲、AVFoundation方式比較、VisualTrackへの一般化、素材時刻対応、トリム、デコード・世代管理、Metal合成、保存version 6案、出力の段階分け、実装順・受入基準を記録。docs/ARCHITECTURE.mdとAGENTS.mdに参照・知見を追記。
- 採用候補: AVAudioPlayerを主時計としAVAssetReaderで必要な映像を取得。技術検証で性能を確認して確定する。動画内音声は読まない。同期再生の第1段階では動画配置ありの出力を明示的に制限し、第2段階で対応する案。
- 整理フェーズ: 共通配置モデルとデコード責務を分離。確定要件と提案値、既存実装と次期設計を区別し、時刻・トリム・キャッシュ・非同期競合の整合性をレビュー。
- 検証: 関連コードとApple公式API資料を確認。文書のみのためアプリビルド・コードテストは対象外。git diff --check成功。
- 未解決: reader方式のシーク速度・3段同時再生・実音画偏差は未測定。実行中の処理・障害なし。
- 次: タイムコード動画とクリック音でAVAssetReaderのPTS選択・シーク・3段性能を検証し、方式を確定後に共通モデルから実装する。

# タイムラインのスナップ単位（完了）

- 最終更新: 2026-11-11 09:19 JST。全音符・2分・4分・8分・16分音符から選択し、制御点の追加・横移動にも同じ単位を適用する。
- TimelineSnapGrid・TimelineDisplaySettings・PlacementEditor・Appで選択と保存を接続。ImageEditor・TimelineViewの表示とREADME・設計書・AGENTSを更新。BPM復元・変更の共通処理で選択単位を保持する。
- AppLifecycleTestsとImageAnimationTestsで設定の選択・復元と制御点の操作を検証。制限外で全53件成功（/tmp/my_movie-snap-test-full.log）。制限環境ではペーストボード・Metal・動画出力・dsymutilにアクセスできなかった。
- 制限外で ./scripts/build-app.sh 成功（/tmp/my_movie-snap-build-full.log）。最新の dist/MV Studio.app の署名と git diff --check を確認。実行中の処理・障害なし。手動の画面操作は未実施。次: 最新アプリのタイムライン上部で「スナップ」を選択し、「制御点スナップ」をオンにして制御点を追加・移動する。

# タイムライン行の最小高さ（完了）

- 最終更新: 2026-11-11 09:13 JST。歌詞・画像・オートメーション行の最小高さを20・21・27ptに変更。
- TimelineHeights.swiftとTimelineView.swiftを更新。コンパクト時はクリップ名とトリム、レーンの名前とキーを表示する。ラベルとトリムの描画をクリップ間で共有し、グラフの余白を描画・ヒット判定で統一した。TimelineTests・ProjectStorageTests・AGENTS・docs/IMAGE_ANIMATION.mdを更新。
- 全53テスト成功。各行の最小値、コンパクト表示でのキー選択とレーン開閉、最小値の保存と復元を確認（/tmp/my_movie-compact-rows-test.log）。
- ./scripts/build-app.sh 成功、最新dist/MV Studio.appの署名と git diff --check を確認（/tmp/my_movie-compact-rows-build.log）。実行中の処理・障害なし。実画面での手動操作は未実施。次は最新版で行の境界を上へドラッグする。

# プロジェクト別のタイムライン高さ（完了）

- 最終更新: 2026-11-11 09:08 JST。要件はクリップ行とオートメーションレーンの境界をドラッグして高さを調整し、全体の高さとともにプロジェクトごとに保存すること。
- TimelineHeights.swift・ProjectFile.swiftに保存形式と検証を追加。TimelineView.swift・TimelineDivider.swift・PlacementEditor.swift・App.swiftで仮表示、確定、保存、復元を接続。行の高さ変更と縦スクロールで再利用する表示更新を整理。README・AGENTS・docs/IMAGE_ANIMATION.mdを更新。
- 制限外で全53テスト成功。行ごとの拡大・縮小、取消、後続レーンのキー操作、全体高さの復元、プロジェクト保存の往復と未設定時の初期値を確認（/tmp/my_movie-row-test-full.log）。
- ./scripts/build-app.sh 成功。最新dist/MV Studio.appの署名と git diff --check を確認（/tmp/my_movie-row-build.log）。実行中の処理・障害なし。実画面での手動操作は未実施。次は最新アプリで行の下端をドラッグし、プロジェクトを開き直して高さを確認する。

# タイムラインの高さ調整（完了）

- 最終更新: 2026-11-11 08:57 JST。要件は再生ボタンと全曲シークバーの上の境界線を上下に動かし、タイムラインを広げてプレビューを小さくすること。
- App.swift・PlacementEditor.swift・TimelineDivider.swiftを更新。画像タブでも十分な調整幅を確保するため、インスペクターのタブを固定し、設定を縦スクロール可能にした。プレビューの現在の高さをドラッグの上限計算に再利用するよう整理。README・AGENTS・AppLifecycleTestsを更新。
- 制限外で全52テスト成功。AppKitのドラッグイベントで上下のサイズ変更、タブ切替、最小ウィンドウ、設定欄のスクロールを検証（/tmp/my_movie-divider-test-full.log）。
- ./scripts/build-app.sh 成功、最新dist/MV Studio.appの署名とgit diff --checkを確認（/tmp/my_movie-divider-build.log）。実行中の処理と障害なし。実画面での手動操作は未実施。次は最新アプリを起動し、再生操作列の上にある境界線をドラッグする。

# クリップの右クリックメニューとDelete（完了）

- 最終更新: 2026-11-11 08:46 JST。要件: 歌詞・画像クリップの右クリックで切り取り・コピー・貼り付け・複製、Deleteで削除。
- 実装・整理完了。ClipClipboard.swift、TimelineView.swift、PlacementEditor.swift、ClipShortcutTests.swift、README.md、AGENTS.mdを更新。左クリックと判定・選択処理を共有し、右クリックで再生位置を維持。切り取りとDeleteで削除処理を共有。
- 全52テスト成功。右クリック対象・再生位置・複製・前方/後方Delete・制御点の優先を確認（/tmp/my_movie-clip-menu-test.log）。
- ./scripts/build-app.sh 成功（/tmp/my_movie-clip-menu-build.log）。dist/MV Studio.app の署名と git diff --check を確認。実行中の処理・障害なし。実画面の操作は未実施。次: 最新アプリでクリップの右クリックメニューとDeleteを利用する。

# タイムラインのクリップショートカット（完了）

- 最終更新: 2026-11-11 08:39 JST。要件: 歌詞・画像クリップの⌘X/C/V/D。
- 方針: 再生位置へ貼り付け、元の終端へ複製。区間長を保持し、重複・曲末超過は既存の検証で拒否。画像は選択行へ貼り付け、コピーした歌詞の連結は解除。
- 実装・整理完了。StudioWindow、App、PlacementEditor、ClipClipboard、TimelineView、LyricsEditor、LyricsChaining、ImageTrack、README、AGENTS、ClipShortcutTests、UndoTestsを更新。全52テスト成功（/tmp/my_movie-clip-shortcuts-test.log）。
- ./scripts/build-app.sh 成功（/tmp/my_movie-clip-shortcuts-build.log）。dist/MV Studio.app の署名と git diff --check を確認。実行中の処理・障害なし。実画面の操作は未検証。次: 最新版アプリでクリップを選択して⌘X/C/V/Dを使う。

# オートメーションレーンの削除（完了）

- 最終更新: 2026-11-11 08:31 JST。要件: レーン左側の右クリックメニューから該当パラメーターのオートメーションを削除する。
- TimelineView.swiftで左欄の判定を範囲編集と共有し、選択クリップの該当カーブを既存の確定経路で削除する。基準値は固定値として保持。ImageAnimationTests.swift、docs/IMAGE_ANIMATION.md、AGENTS.mdを更新。
- 制限外で全50テスト成功（/tmp/my_movie-lane-removal-test-full.log）。AppKitの右クリックイベントによるメニュー取得・削除アクションを検証。実画面での操作は未実施。
- ./scripts/build-app.sh 成功、dist/MV Studio.app 生成済み（/tmp/my_movie-lane-removal-build.log）。署名検証と git diff --check 成功。実行中の処理・障害なし。次: 生成済みアプリでレーン左欄から削除を利用する。

# 光の粒子2の加算合成・発生数・彩度（完了）

- 最終更新: 2026-11-11 00:54 JST。光の粒子2を加算合成にし、発生数と彩度を編集可能にする。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、MetalSceneRenderer.swift、Shaders/Scene.metal、ImageEffectsTests.swift、UndoTests.swift。整理フェーズでは既存の加算パイプライン、DragValueField、固定粒子テーブルを再利用し、彩度は描画側だけで評価する構成を確認。README、設計書、AGENTS.mdを更新。
- 検証: 全50件成功。加算合成、彩度0%、200粒描画、発生数と彩度の編集・保存・Undo/Redo、項目未保存時の既定値、MP4出力を確認（`/tmp/my_movie-orb-controls-test.log`）。
- 生成: `./scripts/build-app.sh` 成功。最新の `dist/MV Studio.app` の署名と同梱シェーダーを確認（`/tmp/my_movie-orb-controls-build.log`）。git diff --check成功。
- 次: 最新アプリで「光の粒子2」の発生数と彩度を調整する。アプリ画面での目視確認は未実施。実行中の処理と未解決の障害なし。

# 光の粒子2の軌道と透過合成（完了）

- 最終更新: 2026-11-11 00:49 JST。粒ごとに軌道を拡縮・回転させ、粒子の外は元画像をそのまま表示する。
- 変更: ImageEffects.swift、MetalSceneRenderer.swift、Shaders/Scene.metal、ImageEffectsTests.swift。全画面パスを除去し、共通インスタンス描画を再利用。軌道の固定パラメーターと時刻評価を分離。README、docs/IMAGE_EFFECTS.md、AGENTS.mdも更新。
- 検証: 全50件成功。軌道のばらつきと位相保持、粒子外で背景色が完全一致すること、MP4出力を確認（`/tmp/my_movie-orb-motion-test.log`）。
- 生成: `./scripts/build-app.sh` 成功。最新の `dist/MV Studio.app` の署名と同梱シェーダーを確認（`/tmp/my_movie-orb-motion-build.log`）。git diff --check成功。
- 次: 最新アプリで「光の粒子2」をプレビューする。GUIの目視確認は未実施。実行中の処理と未解決の障害なし。

# 光の粒子2（完了）

- 最終更新: 2026-11-11 00:43 JST
- 要件: 提供されたシェーダーを参考に画像クリップ演出「光の粒子2」を追加する。
- 完了: 150粒の固定RGB色・正弦／余弦軌道・距離による光の重なりを実装し、画像へ透過合成。速度と不透明度を編集でき、左トリムで位相を保持する。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、ImageAnimation.swift、MetalSceneRenderer.swift、Shaders/Scene.metal、ImageEffectsTests.swift、UndoTests.swift、StudioTests.swift、README、docs、AGENTS.md、PROGRESS.md。
- 整理: 軌道と配色はモデル、描画データの転送はレンダラー、光の重なりはMetalへ分離。数値編集は共通DragValueFieldを再利用。
- 検証: 全50件成功。軌道・保存復元、Metal描画、編集とUndo/Redo、動画出力を確認（`/tmp/my_movie-orbs-test-full.log`）。git diff --check成功。
- 生成: `./scripts/build-app.sh` 成功。最新の `dist/MV Studio.app` を生成し、署名と同梱シェーダーの一致を確認（`/tmp/my_movie-orbs-build.log`）。
- 次: 最新アプリで画像クリップを選び「追加演出 → ＋ 演出を追加 → 光の粒子2」を選択する。GUIでの目視確認は未実施。実行中の処理と未解決の障害なし。

# 雪の追加演出（完了）

- 最終更新: 2026-11-11 00:36 JST
- 要件: 提供されたシェーダーを参考に画像クリップ演出「雪」を追加する。
- 完了: 設定モデル・編集欄・Metal合成・左トリムを接続。軌道、保存、Metal描画、Undo、動画出力の既存テストを拡張。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、ImageAnimation.swift、MetalSceneRenderer.swift、Shaders/Scene.metal、ImageEffectsTests.swift、UndoTests.swift、StudioTests.swift、PROGRESS.md。
- 整理: 落下位相と座標計算を分離し、粒子の乱数・折り返し・インスタンス描画と既存編集経路を再利用。README、設計書、AGENTS.mdを更新。git diff --check成功。
- 検証: 制限環境で49件中46件成功。ペーストボード、Metal、動画出力の3件は環境制限で失敗（`/tmp/my_movie-snow-test.log`）。
- 検証: 制限外で全49件成功。雪の輪郭、上段の遮蔽、不透明度0%、編集と自動保存・Undo/Redo、雪を含むMP4出力を確認（`/tmp/my_movie-snow-test-full.log`）。
- 生成: `./scripts/build-app.sh` 成功。最新の `dist/MV Studio.app` を生成し、署名と同梱シェーダーの一致を確認（`/tmp/my_movie-snow-build.log`）。
- 次: 最新アプリで画像クリップを選び「追加演出 → ＋ 演出を追加 → 雪」を選択する。GUIの目視確認は未実施。実行中の処理なし。

# 火の粉の揺れの速さ（完了）

- 最終更新: 2026-11-11 00:27 JST
- 要件: 参考シェーダーに近い、ゆったりとした火の粉の揺れに調整する。
- 完了: 「揺れの速さ」を0〜200%で編集し、初期値と未設定時は40%。100%は変更前の揺れの速さ、0%は揺れなし。上昇・横風・明滅から分離。編集は既存のDragValueField、保存、Undo/Redoを使用。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、ImageEffectsTests.swift、README.md、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。
- 検証: 40%での速度変化の低減、0%での揺れ停止、明滅への非干渉、保存と既定値、Metal描画、MP4を含む48件に成功（`/tmp/my_movie-ember-sway-test.log`）。
- 生成: `./scripts/build-app.sh`、署名検証、`git diff --check` に成功。最新の `dist/MV Studio.app` を生成（`/tmp/my_movie-ember-sway-build.log`）。
- 次: 「舞い上がる火の粉」の「揺れの速さ」を調整する。実行中の処理なし。

# 火の粉の補間ノイズ（完了）

- 最終更新: 2026-11-11 00:19 JST
- 要件: 添付されたJan Mrózのシェーダーを参考に、既存の「舞い上がる火の粉」を更新する。
- 完了: 2層の補間ノイズで上昇中の流れと明滅を作り、粒ごとに橙色の細長い芯と光のにじみの向き・幅を変えた。固定シードと時刻から軌道を再現する。
- 変更: ImageEffects.swift、Shaders/Scene.metal、ImageEffectsTests.swift、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。
- 検証: 上昇中の速度変化、保存とトリム、Metalの画素比較、MP4出力を含む全48件に成功（`/tmp/my_movie-ember-noise-test.log`）。
- 生成: `./scripts/build-app.sh`、署名確認、同梱シェーダー照合、`git diff --check` に成功。最新の `dist/MV Studio.app` を生成（`/tmp/my_movie-ember-noise-build.log`）。
- 次: 最新アプリの「舞い上がる火の粉」を再生して確認する。実行中の処理なし。

# 光の粒子の複数発生源（完了）

- 最終更新: 2026-11-11 00:14 JST
- 要件: 同じ画像クリップ内で光の粒子の発生源を複数指定する。
- 完了: 最大4つの発生源を追加・削除し、映像左上を原点とする1080p基準のX・Yで軌道中心を編集できる。座標・位相は個別、粒の個数や色などは共有。発生源が未保存のプロジェクトはX960・Y508に1つ置く。編集の自動保存・Undo、共通Metal描画に対応。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、MetalSceneRenderer.swift、ImageEffectsTests.swift、UndoTests.swift、README.md、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。
- 検証: 複数の中心と保存、発生源の追加・座標編集・削除・Undo、同一フレームの2発生源の画素比較、MP4書き出しを含む全48件に成功（`/tmp/my_movie-multiple-emitters-test.log`）。
- 生成: `./scripts/build-app.sh`、署名確認、`git diff --check` 成功。最新の `dist/MV Studio.app` を生成（`/tmp/my_movie-multiple-emitters-build.log`）。
- 次: 「光の粒子」の発生源欄で＋を押し、番号ごとにX・Yを調整する。実行中の処理なし。

# Magic particlesを参考にした光の粒子（完了）

- 最終更新: 2026-11-11 00:03 JST
- 要件: 提供されたShadertoyの粒子の軌道と色を「光の粒子」に反映する。
- 完了: 添付コードの軌道と光り方を参考に、発光点の過去位置に生じる粒・星形の明滅・色相の循環を独自実装。初期値は90粒と青紫の基準色。保存済みの個数と色を読み込み、色を色相循環の起点にする。位置、寿命、色を時刻と固定シードから求める。Shadertoy本体の取得には失敗し、添付コードを参照した。
- 変更: ImageEffects.swift、MetalSceneRenderer.swift、Shaders/Scene.metal、ImageEffectsTests.swift、README.md、docs/IMAGE_EFFECTS.md、AGENTS.md、PROGRESS.md。
- 検証: 軌道、曲線の強さ、停止時の明滅、保存・トリム、星形と色相の画素検証、MP4書き出しを含む全47件に成功（`/tmp/my_movie-magic-test.log`）。
- 生成: `./scripts/build-app.sh`、署名確認、同梱シェーダー照合、`git diff --check` に成功。最新の `dist/MV Studio.app` を生成（`/tmp/my_movie-magic-build.log`）。
- 次: 最新アプリで「追加演出 → 光の粒子」の動きと色を確認する。実行中の処理なし。

# 舞い上がる火の粉（完了）

- 最終更新: 2026-11-10 23:59 JST
- 要件: Shadertoyのwl2Gzcを参考に、新しい画像クリップ演出「舞い上がる火の粉」を追加する。
- 完了: 参照先を明記したOBS移植版で確認した暖色の芯、にじみ、奥行き、フェードを、固定シードの上昇・揺れとMetalの加算合成で表現。個数・大きさ・上昇速度・横風・明るさを編集でき、自動保存・Undo/Redo・左トリム時の位相保持に対応。Shadertoy本体の直接確認は取得制限により未実施。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、ImageAnimation.swift、MetalSceneRenderer.swift、Shaders/Scene.metal、ImageEffectsTests.swift、UndoTests.swift、StudioTests.swift、README、関連設計書、AGENTS.md、PROGRESS.md。
- 検証: 軌道、保存・再読込、範囲検証、編集とUndo/Redo、暖色と光のにじみの画素比較、上段の遮蔽、MP4出力を含む全47件成功（`/tmp/my_movie-embers-test.log`）。
- 生成: `./scripts/build-app.sh`、署名確認、同梱シェーダー照合、`git diff --check` に成功。最新の `dist/MV Studio.app` を生成（`/tmp/my_movie-embers-build.log`）。
- 次: 画像クリップを選び「追加演出 → ＋ 演出を追加 → 舞い上がる火の粉」を選択する。実行中の処理なし。

# 光の粒子の曲線の強さ（完了）

- 最終更新: 2026-11-10 23:46 JST
- 要件: 光の粒子の曲線の動きの強さを指定できるようにする。
- 完了: DragValueFieldで「曲線の強さ」を0〜200%で編集し、自動保存・Undo/Redoと共通の粒子描画へ反映。既定100%、未保存時も100%。0%は加減速する直線、200%は100%の2倍の横振れ。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、ImageEffectsTests.swift、docs/IMAGE_EFFECTS.md、README.md、AGENTS.md、PROGRESS.md。
- 検証: 0%の直進と加減速、200%の振れ幅、保存と既定値、範囲外の拒否、Metal描画と動画書き出しを含む全46件が成功（`/tmp/my_movie-particle-curve-test.log`）。
- 生成: `./scripts/build-app.sh`、署名確認、`git diff --check` に成功。最新の `dist/MV Studio.app` を生成（`/tmp/my_movie-particle-curve-build.log`）。
- 次: 最新アプリの「画像・演出 → 追加演出 → 光の粒子」で調整する。実行中の処理・未解決事項なし。

# 光の粒子の動きとサイズ（完了）

- 最終更新: 2026-11-10 23:36 JST
- 要件: 光の粒子にサイズと速さの個体差を付け、緩やかな加減速を繰り返す曲線の動きにする。
- 完了: 基準直径・速度に粒子ごとの0.55〜1.45倍の倍率を適用。6〜12秒周期の加減速と、横方向の正弦波から軌道を直接評価。基準速度0は位置を固定し、明滅を続ける。クリップ相対時刻と固定シードを使い、シーク・保存・左トリム時の再現性を維持。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、ImageEffectsTests.swift、docs/IMAGE_EFFECTS.md、README.md、AGENTS.md、PROGRESS.md。
- 検証: 粒子の直径差・速度差・曲線・加減速・速度0、保存とトリム、Metal描画、動画書き出しを含む46件が成功（`/tmp/my_movie-particle-motion-test.log`）。
- 生成: `./scripts/build-app.sh` と署名検証に成功。最新の `dist/MV Studio.app` を生成（`/tmp/my_movie-particle-motion-build.log`）。
- 次: 最新アプリを開いて「光の粒子」の基準直径と基準速度を調整する。実行中の処理・未解決事項なし。

# 画像クリップの追加演出（実装完了）

- 最終更新: 2026-11-10 09:49 JST
- 要件: 画像クリップのガウスブラー、ブルーム、光の粒子を設定し、Metalでプレビューと書き出しを共通化する。
- 完了: 「画像・演出」の折りたたみ式追加演出、DragValueField、仮プレビュー、取消、自動保存、Undo/Redo、version 5保存とversion 4読込、左トリム時の粒子位相保持。Metalで変形・粒子・合成、Core Imageで色変換・ブラー。内部960×540のプレビューと1080p/30fpsのH.264／AAC出力を共通化。曲末の端数映像フレームを保持し、同じAVAssetWriterで音声を元の長さで出力する。
- 変更: ImageEffects.swift、ImageEffectsEditor.swift、ImageEditor.swift、ImageTrack.swift、ImageAnimation.swift、ProjectFile.swift、MetalSceneRenderer.swift、PreviewView.swift、Scene.swift、App.swift、VideoExporter.swift、Shaders/Scene.metal、Package.swift、scripts/build-app.sh、関連テスト、READMEと関連設計書、AGENTS.md、PROGRESS.md。
- 検証: 通常45件と一時の60秒負荷検証1件がすべて成功（`/tmp/my_movie-effects-final-tests.log`）。3段すべてに全演出を適用して1800枚の表示時刻と60秒の音声を確認。Apple M1のプレビュー描画経路p95 13.1ms（`/tmp/my_movie-effects-verified.log`）、最終書き出しのサンプル時点のメモリ699〜720MiB。Intel Macでの実機計測は未実施。
- 生成: `./scripts/build-app.sh` 成功。最新の `dist/MV Studio.app` を生成し、署名検証と同梱シェーダーの内容一致を確認（`/tmp/my_movie-effects-release-final.log`）。`git diff --check` 成功。
- 次: アプリを開き、画像クリップ選択後に「追加演出 → ＋ 演出を追加」から設定する。実行中の処理なし。

# 画像クリップの追加演出（設計完了）

- 最終更新: 2026-11-10 09:21 JST
- 要件: 画像クリップにブラー、ブルーム、光の粒子を重ねる機能を設計し、Metalの採用を検討する。
- 完了: 編集・保存、作用範囲、合成順、粒子の時刻評価、MetalとCore Imageの分担、実装順と受け入れ条件を記載。既存の未コミット変更を保持。
- 変更: docs/IMAGE_EFFECTS.md、docs/ARCHITECTURE.md、docs/IMAGE_TIMELINE.md、AGENTS.md、PROGRESS.md。
- 検証: 現行の描画・保存・編集コードとの対応、Apple公式API、設計書への相対リンク、差分の空白エラーを確認。文書のみの変更のためビルド対象外。
- 未解決・次の手順: 実装着手時に共通MetalフレームのMTKView／AVAssetWriter出力を試作し、基準Macで色・アルファ・音画同期・性能を測る。実行中の処理なし。

# 選択中のプリセットの上書き（完了）

- 最終更新: 2026-11-10 09:12 JST
- 要件: プリセットメニューに、現在選んでいるプリセット名を表示した上書き項目を追加する。
- 状態: 名前付きの上書き項目と選択マークを実装。新規保存と適用で選択、プロジェクト読込成功時に解除。書込みとエラー表示を共通化。作業前の未コミット変更を保持。
- 変更: PresetStore.swift、PresetMenu.swift、LyricsEditor.swift、SpectrumEditor.swift、App.swift、PresetStoreTests.swift、UndoTests.swift、README.md、AGENTS.md、PROGRESS.md。
- 検証: 全43件成功（/tmp/my_movie-preset-overwrite-test.log）。未選択時の無効化、名前・チェック表示、対象だけの更新、無効な上書きの拒否、選択解除を確認。
- 生成: `./scripts/build-app.sh`、署名検証、`git diff --check` 成功（/tmp/my_movie-preset-overwrite-build.log）。最新の `dist/MV Studio.app` を生成済み。
- 次: 最新アプリでプリセットを適用または新規保存し、設定を調整後に「名前」を上書きで更新する。実行中の処理・未解決事項なし。

# スペクトラムのバー上辺を傾ける（完了）

- 最終更新: 2026-11-10 09:04 JST
- 要件: バーが担当する範囲の始まりと終わりの帯域に応じて、各バーの上辺を傾ける。
- 状態: 共通描画でバー左右の帯域境界を補間し、傾斜付きのパスを描画する。余白0%で境界の座標と高さを共有。折れ線とバーの時間補間を共通化。作業前の未コミット変更を保持。
- 変更: Scene.swift、Spectrum.swift、StudioTests.swift、README.md、docs/ARCHITECTURE.md、AGENTS.md、PROGRESS.md。
- 検証: 全43件成功。傾斜の方向、時間補間、余白0%での接続、既存の折れ線とMP4出力を確認（/tmp/my_movie-spectrum-bar-test.log）。
- 生成: `./scripts/build-app.sh`、署名検証、`git diff --check` 成功（/tmp/my_movie-spectrum-bar-build.log）。最新の `dist/MV Studio.app` を生成済み。
- 次: 最新アプリで「スペクトラム → バー」を選び、曲を再生して確認する。実行中の処理・未解決事項なし。

# 歌詞・スペクトラムの共通プリセット（完了）

- 最終更新: 2026-11-10 08:50 JST
- 要件: 歌詞とスペクトラムの設定を、保存先を選ばず保存し、別のプロジェクトで適用する。
- 状態: 各タブの「プリセット」で名前を付けて保存・適用できる。アプリ共通の固定保存先に種類別のJSONを保存。同種の同名プリセットは上書きしない。歌詞は書式・縁取りのみを適用し、既存の本文・区間・選択を維持。
- 整理: 保存とメニューを共通化。設定値の検証、適用後のプレビュー・履歴・自動保存は既存経路を再利用。作業前の未コミット変更を保持。
- 変更: Sources/MVStudioのPresetStore、PresetMenu、Lyrics、LyricsEditor、Spectrum、SpectrumEditor、App、PlacementEditor、ProjectFile。PresetStoreTests、UndoTests、README、docs/ARCHITECTURE、AGENTS、PROGRESS。
- 検証: macOSサービスへアクセスできる環境で全42件成功（/tmp/my_movie-presets-test-final.log）。固定先相当の別ストアからの再読み込み、名前と設定値の検証、メニュー適用、プレビュー、自動保存、Undo/Redoを確認。git diff --check成功。
- 生成: `./scripts/build-app.sh` と署名検証成功（/tmp/my_movie-presets-build-final.log）。最新の `dist/MV Studio.app` を生成済み。
- 次: 最新アプリでプロジェクトを開き、対象タブの「プリセット → 現在の設定を保存…」で登録し、別のプロジェクトの同じタブで適用する。実行中の処理・未解決事項なし。

# 歌詞のフォントと描画位置（完了）

- 最終更新: 2026-11-10 08:32 JST
- 要件: 歌詞タブでフォントサイズ、映像上の描画位置、フォントの種類を指定可能にする。
- 状態: LyricsTrackの書式モデル、共通Core Text描画、歌詞タブのフォントと数値欄を実装。数値の範囲・保存検証を共通化し、DragValueFieldと既存の履歴・自動保存を再利用。作業前の未コミット変更を維持。
- 変更: Lyrics.swift、LyricsEditor.swift、LyricsTests.swift、UndoTests.swift、PROGRESS.md。
- 検証: 全41件成功（/tmp/my_movie-lyrics-typography-test.log）。座標とサイズによる描画差、フォント切替と代替描画、保存復元、Undo/Redo、既存形式の初期値、最小ウィンドウ配置を確認。git diff --check成功。
- 文書: README、docs/TIMELINE.md、docs/ARCHITECTURE.md、AGENTS.mdを更新。
- 生成: ./scripts/build-app.sh と codesign --verify --strict 成功（/tmp/my_movie-lyrics-typography-build.log）。最新 dist/MV Studio.app を生成済み。
- 次: 最新アプリの「歌詞」タブで歌詞の表示中にフォント・サイズ・X/Yを調整する。実行中の処理・未解決事項なし。

# 数値欄のドラッグ操作（完了）

- 最終更新: 2026-11-10 08:27 JST
- 要件: 編集可能な数値欄で左右ドラッグによる増減、ダブルクリックによる直接入力、ホイールクリックによる初期値復元を提供する。
- 実装: スペクトラムの5欄、BPM・拍開始、歌詞・画像の開始/終了でDragValueFieldを使用。マウスを離すと1回確定し、Escで取り消す。スペクトラムはドラッグ中にプレビューのみ更新する。時刻確定には既存の拍スナップ・区間検証を適用する。
- 整理: ドラッグ値の追跡と取消をDragValueField、入力中のホイールクリックをStudioWindowに集約。従来の確定・保存・Undo/Redoの経路を再利用。
- 変更: DragValueField、StudioWindow、App、PlacementEditor、SpectrumEditor、LyricsEditor、ImageEditor、関連テスト、README、AGENTS、PROGRESS。作業前の未コミット差分を維持。
- 検証: 全40件成功（/tmp/my_movie-number-drag-test.log）。ダブルクリック入力、左右ドラッグ、スペクトラムの仮表示と取消、確定・保存・Undo/Redo・初期値復元、歌詞時刻の確定を確認。git diff --check成功。
- 生成: ./scripts/build-app.sh と codesign --verify --strict 成功（/tmp/my_movie-number-drag-build.log）。最新 dist/MV Studio.app を生成済み。
- 次: 最新アプリで数値欄を左右にドラッグして調整する。実行中の処理・未解決事項なし。

# スペクトラムの位置・サイズ調整（完了）

- 最終更新: 2026-11-10 08:20 JST
- 要件: 4帯域を追加し、黒い半透明背景を削除。サイズ、バー間の余白、XY座標を調整可能にする。
- 実装: 幅・高さとXYは1080p基準のpx、原点は映像左上。バーの余白は中心間隔に対する0〜90%。プレビュー・動画出力・自動保存・Undo/Redoに対応し、レイアウトが未設定のプロジェクトは初期値を使う。
- 整理: 入力範囲と保存検証で定義を共有。バーを一つのパスにまとめ、余白0で隣接するバーの境界に線が出ないようにした。
- 変更: Spectrum、SpectrumEditor、PlacementEditor、App、ProjectFileと関連テスト、README、設計書、AGENTS、PROGRESS。作業前の未コミット差分を維持。
- 検証: 全40件成功（/tmp/my_movie-spectrum-layout-test.log）。4帯域、サイズ・座標・余白・背景なしの描画、タブ切替時の値確定とUndo/Redo、保存復元、MP4上の色と配置を確認。git diff --check成功。
- 生成: ./scripts/build-app.sh と codesign --verify --strict 成功（/tmp/my_movie-spectrum-layout-build.log）。最新 dist/MV Studio.app を生成済み。
- 次: 最新アプリの「スペクトラム」タブで幅・高さ、位置、バーの余白を調整する。実行中の処理・未解決事項なし。

# スペクトラム表示設定（完了）

- 最終更新: 2026-11-10 08:13 JST
- 要件: 「歌詞」「画像・演出」の隣に「スペクトラム」タブを追加し、バー／折れ線、色、分解度を設定できるようにする。
- 実装: オン・オフと8/16/32/64帯域を選択でき、既定は水色の32本バー。64対数帯域の解析結果を集約するため再解析不要。プレビューとMP4出力で同じ描画を使用し、設定は自動保存・Undo/Redoに対応する。タブ切替時は直前のタイムラインを維持する。
- 整理: RGB色を歌詞と共有し、保存・履歴からの設定復元を共通化。帯域境界は音声解析ごとに一度計算する。version 4で新設定が未指定の場合は初期値を使用。
- 変更: Sources/MVStudioのApp、PlacementEditor、AudioAnalyzer、Scene、Spectrum、SpectrumEditor、RGBColor、Lyrics、LyricsEditor、ProjectFileと関連テスト、README、設計書、AGENTS、PROGRESS。作業前の未コミット差分を維持。
- 検証: macOSサービスにアクセスできる環境で全39件成功（/tmp/my_movie-spectrum-final-test.log）。タブの配置と切替、バー本数、折れ線と指定色のMP4出力、設定の復元とUndo/Redoを確認。git diff --check成功。
- 生成: ./scripts/build-app.sh と codesign --verify --strict 成功（/tmp/my_movie-spectrum-build.log）。最新 dist/MV Studio.app を生成済み。
- 次: 最新アプリで音声を開き、右上の「スペクトラム」タブで表示を調整する。実行中の処理・未解決事項なし。

# Option＋ホイールで再生位置を移動（完了）

- 最終更新: 2026-11-10 07:47 JST
- 要件: タイムライン上で Alt（Option）＋ホイールを使って再生位置を前後に動かす。拡大中は細かく、縮小中は大きく移動する。
- 方針: 共通TimelineViewから既存のシーク処理を呼ぶ。表示中の時間幅を基準に移動量を算出し、曲頭・曲末で止める。
- 状態: 表示幅に比例するシークを実装。縦デルタの取得を既存ズームと共有し、通常のシーク経路で再生位置・プレビューを同期する。
- 変更: Sources/MVStudio/TimelineView.swift、Tests/MVStudioTests/TimelineTests.swift、README.md、docs/TIMELINE.md、AGENTS.md、PROGRESS.md。
- 検証: 全38件成功（/tmp/my_movie-option-wheel-test.log）。拡大率に応じた移動量、前後移動、曲端、手動スクロール後の再生位置表示を確認。git diff --check成功。
- 生成: ./scripts/build-app.sh と codesign --verify --strict 成功（/tmp/my_movie-option-wheel-build.log）。最新 dist/MV Studio.app を生成済み。
- 次: 最新アプリで音声を開き、拡大率を変えながらタイムライン上で Option＋ホイールを使う。実行中の処理・未解決事項なし。

# Shift＋ホイールでタイムラインを横スクロール（完了）

- 最終更新: 2026-11-10 07:46 JST
- 要件: Shift＋ホイールで歌詞・画像・オートメーションのタイムラインを水平スクロールする。
- 方針: 再生位置と独立した表示位置を共通TimelineViewで管理し、曲の両端で止める。⌘＋ホイールのズームと通常の縦スクロールは維持する。
- 状態: 共通表示位置・追従復帰・曲端制限を実装し、座標固定の判定を整理。README、docs/TIMELINE.md、AGENTS.mdを更新。
- 変更: Sources/MVStudio/{TimelineView,TimelineGeometry,PlacementEditor,App}.swift、Tests/MVStudioTests/TimelineTests.swift、上記文書とPROGRESS.md。
- 検証: macOSサービスへアクセスできる環境で全37件成功（/tmp/my_movie-shift-wheel-test.log）。縦ホイール・横デルタ、曲端、再生位置維持、タブ間の表示位置共有を確認。git diff --check成功。
- 生成: ./scripts/build-app.sh と codesign --verify --strict 成功（/tmp/my_movie-shift-wheel-build.log）。最新 dist/MV Studio.app を生成済み。
- 次: 最新アプリで音声を開き、タイムライン上で Shift＋ホイールを使う。実行中の処理・未解決事項なし。

# クリップ両端のホバー表示（完了）

- 最終更新: 2026-11-10 00:06 JST
- 要件: クリップ左右端のトリム可能な範囲にポインタを置くと、掴める領域を黄色で表示する。
- 状態: 歌詞・画像のホバー中の端だけを黄色に表示。狭いクリップは左右半分まで、切れている部分は表示範囲に制限する。
- 整理: TimelineViewで歌詞・画像のクリック判定とホバー描画のトリム領域を共有。歌詞のカーソル領域も同じ計算を利用。
- 変更: Sources/MVStudio/TimelineView.swift、Tests/MVStudioTests/TimelineTests.swift、README.md、docs/TIMELINE.md、AGENTS.md、PROGRESS.md。
- 検証: 両モードで左右の黄色表示と解除、歌詞左端・画像右端のドラッグを確認。関連7件と全36件成功（/tmp/my_movie-trim-hover-focused.log、/tmp/my_movie-trim-hover-test.log）。git diff --check、./scripts/build-app.sh、署名検証成功（/tmp/my_movie-trim-hover-build.log）。
- 次: 最新dist/MV Studio.appで歌詞・画像クリップの左右端にポインタを置いてドラッグする。実行中の処理・未解決事項なし。

# 制御点追加時の再生位置維持（完了）

- 最終更新: 2026-11-10 00:03 JST
- 要件: オートメーションレーンの空白を左クリックして点を追加したときに、再生位置を移動しない。
- 状態・整理: 新規キーの確定後のシークを除去。保存・選択は既存経路を共用し、既存キーの選択・ドラッグ時はその時刻に移動する。
- 変更: Sources/MVStudio/TimelineView.swift、Tests/MVStudioTests/ImageAnimationTests.swift、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。
- 検証: AppKitで2.52秒クリックが2.5秒にスナップし、再生位置は1.5秒のままであることを確認。全35件成功（/tmp/my_movie-key-add-no-seek-test.log）。git diff --check、./scripts/build-app.sh、署名検証成功（/tmp/my_movie-key-add-no-seek-build.log）。
- 次: 最新dist/MV Studio.appでオートメーションレーンの空白を左クリックする。実行中の処理・未解決事項なし。

# ⌘＋ホイールズームの補間（完了）

- 最終更新: 2026-11-09 23:57 JST
- 要件: 現在のホイールごとのズーム量を維持し、約0.2秒のcubic ease-outで目標の表示範囲へ移動する。
- 状態: 連続入力は直前の目標を基準に倍率を適用し、現在表示している範囲から新しい目標へ約60fpsで補間する。
- 整理: 表示範囲・スライダー・ラベルの描画を共通化。保存は目標変更時のみ。スライダー操作や表示設定の直接変更では補間を中断する。
- 変更: Sources/MVStudio/PlacementEditor.swift、Tests/MVStudioTests/TimelineDisplaySettingsTests.swift、README.md、docs/TIMELINE.md、AGENTS.md、PROGRESS.md。
- 検証: 全35件成功（/tmp/my_movie-smooth-zoom-test.log）。連続入力の倍率、途中フレームと目標への到達、スライダーでの中断を確認。git diff --check、./scripts/build-app.sh、署名検証成功（/tmp/my_movie-smooth-zoom-build.log）。
- 次: 最新dist/MV Studio.appでタイムラインまたはレーン上の⌘＋ホイールを使用する。実行中の処理・未解決事項なし。

# タイムラインの⌘＋ホイールズーム（完了）

- 最終更新: 2026-11-09 23:45 JST
- 要件: タイムラインとオートメーションレーン上のCmd＋ホイールで表示範囲を変え、横方向にズームする。
- 状態: 再生位置を基準に2〜300秒の横ズーム。曲全体から拡大できる場合は固定範囲へ切替。通常の縦スクロールとドラッグ中の座標固定を維持。
- 整理: TimelineViewが入力を受け取り、PlacementEditorのスライダー・表示ラベル・保存通知の経路を共用。
- 変更: Sources/MVStudio/{TimelineView,PlacementEditor}.swift、Tests/MVStudioTests/TimelineDisplaySettingsTests.swift、README.md、docs/TIMELINE.md、AGENTS.md、PROGRESS.md。
- 検証: 全35件成功（/tmp/my_movie-wheel-zoom-test.log）。歌詞・画像の展開レーン、スライダー同期、上下限、曲全体切替、再生位置維持を確認。git diff --check、./scripts/build-app.sh、署名検証成功（/tmp/my_movie-wheel-zoom-build.log）。
- 次: 最新dist/MV Studio.appでタイムラインまたはレーン上で⌘＋ホイールを使用する。実行中の処理・未解決事項なし。

# オートメーション制御点の当たり判定（完了）

- 最終更新: 2026-11-09 23:35 JST
- 要件: 制御点を掴める範囲を広げ、ドラッグ可能な点を少し大きく黄色で表示する。
- 状態: 当たり判定を半径6ptから11ptへ拡張。ホバーと押下で最近傍判定を共有し、ホバー・ドラッグ中は半径6ptの黄色いマーカーを前面に描く。
- 整理: マーカーの座標・描画と当たり判定を共通化し、表示範囲外の点は判定から外した。
- 変更: Sources/MVStudio/TimelineView.swift、Tests/MVStudioTests/ImageAnimationTests.swift、README.md、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。
- 検証: 中心から9pt離れたドラッグと、範囲の内外での黄色マーカー切替を確認。関連3件と全34件成功（/tmp/my_movie-key-hover-focused.log、/tmp/my_movie-key-hover-test.log）。git diff --check、./scripts/build-app.sh、アプリ署名検証成功（/tmp/my_movie-key-hover-build.log）。
- 次: 最新dist/MV Studio.appでレーンの点にポインタを近づけ、黄色になった点をドラッグする。実行中の処理・未解決事項なし。

# オートメーションの基準値と数値リセット（完了）

- 最終更新: 2026-11-09 23:23 JST
- 要件: レーン付きパラメータの基準値変更で上下限を移動し、最小・最大もドラッグ可能にする。ホイールクリックで数値を初期値に戻す。
- 状態: 基準値で上下限・全キーを移動。◇は既存レーンでは補間値のキーを作成する。保存形式はversion 4。
- 整理: DragValueFieldのジェスチャーとImageEditorの対象・仮表示・確定処理を基準値と上下限で共用。拡大率リセットでは正値制約を維持し、上下限が交差する場合も有効な範囲に戻す。
- 変更: Sources/MVStudio/{ImageAnimation,ImageEditor,DragValueField,TimelineView,StudioWindow,App}.swift、Tests/MVStudioTests/{ImageAnimationTests,ProjectStorageTests}.swift、README.md、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。
- 検証: 関連4件と全34件成功（/tmp/my_movie-base-value-focused.log、/tmp/my_movie-base-value-test.log）。git diff --check、./scripts/build-app.sh、アプリ署名検証成功（/tmp/my_movie-base-value-build.log）。
- 次: 最新dist/MV Studio.appで基準値や上下限の左右ドラッグ・ホイールクリックを使用する。実行中の処理と未解決の障害なし。

# オートメーションの開閉と変形入力（完了）

- 最終更新: 2026-11-09 23:14 JST
- 要件: レイヤー名右の薄い > / v でレーンを開閉し、選択変更で閉じないようにする。位置・拡大率・回転はダブルクリックで直接入力、ドラッグで数値調整する。
- 状態: レイヤーごとの開閉状態をクリップ選択から分離。レーンから別クリップを選択可能。変形値のダブルクリック入力・左右ドラッグ・Esc取消を実装。固定値はmouseUp、キーの値は◇で確定する。
- 整理: 数値欄はDragValueFieldでマウス操作を担当し、ImageEditorでプレビュー・保存を管理。TimelineViewのレーン描画・ヒットテストは同じ行座標を共用し、開閉の入口をレイヤー名横に集約。
- 変更: Sources/MVStudio/{DragValueField,ImageEditor,TimelineView,PlacementEditor,StudioWindow,App}.swift、Tests/MVStudioTests/ImageAnimationTests.swift、README.md、docs/IMAGE_ANIMATION.md、AGENTS.md、PROGRESS.md。
- 検証: 関連3件および全34件成功（/tmp/my_movie-automation-controls-focused.log、/tmp/my_movie-automation-controls-test.log）。git diff --check成功。./scripts/build-app.shとアプリ署名検証成功（/tmp/my_movie-automation-controls-build.log）。
- 次: 最新dist/MV Studio.appを開き、キーを持つレイヤーの > / v と、数値のダブルクリック・左右ドラッグを使用する。実行中の処理・未解決の障害なし。

# 画像クリップのアニメーション実装（完了）

- 最終更新: 2026-11-09 22:59 JST
- 要件: docs/IMAGE_ANIMATION.mdの自動アニメ、変形入力、クリップ内グラフ、保存とUndo/Redoを実装し、テストとアプリ生成を行う。
- 状態: 変形と自動アニメの値モデル、version 4保存、共通描画、インスペクター、クリップ内グラフを実装。前回までの未コミット変更を保持。
- 変更: Sources/MVStudio/{ImageAnimation,ImageTrack,Scene,ProjectFile,ImageEditor,TimelineView,App,StudioWindow}.swift、Tests/MVStudioTests/{ImageAnimationTests,ImageTrackTests,ProjectStorageTests,StudioTests,UndoTests}.swift、README.md、docs/{IMAGE_ANIMATION,IMAGE_TIMELINE,TIMELINE,ARCHITECTURE}.md、AGENTS.md、PROGRESS.md。
- 整理: グラフの描画・編集、画像配置の操作、変形値の評価を分離。ドラッグプレビューは同じ素材のデコード済み画像を再利用。拍スナップ有効時も同時刻の既存キーを優先して更新する。
- 検証: macOSサービスにアクセスできる環境で全33件成功（/tmp/my_movie-animation-final-test.log）。AppKitイベントでキー追加・ドラッグ/取消・Delete・拍スナップ切替、保存/Undo/Redo、実MP4で手動の位置キーを確認。git diff --check成功。
- 生成: ./scripts/build-app.shとcodesign --verify --strict成功。最新dist/MV Studio.appを生成済み（/tmp/my_movie-animation-build.log）。
- 次: 最新アプリの「画像・演出」で画像を選択し、再生位置を合わせて数値欄の◇からキーを打つ。旧プロジェクトは別名バックアップと新規作成の導線を使用。実行中の処理なし。実曲での手動GUI操作は未実施。

# 画像クリップのアニメーション設計（設計完了）

- 最終更新: 2026-11-09 22:48 JST
- 要件: トランジェント・拍を自動アニメとして整理し、位置・拡大縮小・回転を画像クリップ内の手動キーで編集する。数値欄のボタンでグラフを作成し、クリックで制御点を追加して最小値・最大値を指定する。
- 状態: 画面、キー編集、補間、トリム、手動と自動の合成、保存、実装順と受け入れ条件を設計。縦軸の範囲は表示用とし、登録済みのキー値を保持する方針を提案。
- 変更: docs/IMAGE_ANIMATION.md、docs/ARCHITECTURE.md、docs/IMAGE_TIMELINE.md、AGENTS.md、PROGRESS.md。
- 検証: 現行の画像配置・スナップ・共通描画・保存形式との接続、相対リンクと差分の空白を確認。文書のみのためアプリのビルド・テストは対象外。
- 次: 実装時はImageClipの値モデル、共通評価、保存形式から着手し、インスペクターとクリップ内グラフを接続する。実行中の処理なし。

# トランジェント連動の画像拡大（完了）

- 最終更新: 2026-11-09 09:24 JST
- 要件: 画像の拍連動拡大を、読み込んだ音声のトランジェントで拡大する機能へ変更する。
- 方針: 音声読込時に短時間の帯域別パワー上昇を検出。プレビューとMP4の共通描画で、最新イベントからの経過時間に応じて拡大を減衰させる。クリップごとのON/OFFと強さを引き継ぎ、BPM・拍開始はタイムライン編集に使う。
- 状態: TransientDetector、AudioFeatures、SceneRenderer、ImageClip、画像編集UI、設計書を更新済み。旧設定のON/OFFと強さはversion 3のキーで保存・復元。前のレイアウト作業の変更は保持。
- 整理: PCM検出、音声時刻からの減衰、クリップ倍率を分離。共通描画でフレームごとにパルスを1回だけ評価。
- 検証: 制限環境で無音・減衰・設定保存は成功。合成した逆相ステレオの持続音と不規則な2打音で、1件の検出漏れを確認し、2打音の前後のパワー比に基づいて閾値を調整。初回ログ /tmp/my_movie-transient-focused.log、再検証ログ /tmp/my_movie-transient-retest.log。
- 最終検証: 全31テスト成功（/tmp/my_movie-transient-final-test.log）。逆相ステレオの不規則な2打音を検出し、MP4の打音直前・直後で画像の拡大を確認。./scripts/build-app.sh 成功（/tmp/my_movie-transient-build.log）、git diff --check とアプリ署名検証成功。
- 変更: Sources/MVStudio/{TransientDetector,AudioAnalyzer,Scene,ImageTrack,ImageEditor}.swift、Tests/MVStudioTests/{StudioTests,ImageTrackTests,ProjectStorageTests,UndoTests}.swift、README.md、docs/{ARCHITECTURE,IMAGE_TIMELINE}.md、AGENTS.md、PROGRESS.md。
- 未解決の障害・実行中処理なし。自動検出は合成音源で検証。次: 最新 dist/MV Studio.app を起動し、「画像・演出」で対象クリップの「トランジェントで拡大」と強さを設定する。

# 編集画面レイアウト（完了）

- 最終更新: 2026-11-09 09:16 JST
- 要件: 左上に動画プレビュー、右上に歌詞・画像の追加と設定、下段全幅にタイムラインを配置する。
- 状態: App・PlacementEditor・LyricsEditor・ImageEditorとREADME・設計書を更新済み。全曲シークと表示範囲も下段に配置。右上の設定幅に合わせて歌詞一覧・入力欄と画像時刻欄を調整。
- 整理: App.installLayoutにウィンドウ制約を集約し、PlacementEditorのインスペクターで表示中の編集ビューを直接切替。旧配置用の固定高さとコンテナを削除。
- 検証: AppKitの最小サイズで両モードの上下・左右関係と収まりを検証し、描画結果を確認。関連3テスト成功（/tmp/my_movie-layout-focused.log）。初回実行では制限環境のメディア・ペーストボードに依存する2件が失敗。
- 最終検証: 全31テスト成功（/tmp/my_movie-layout-final-test.log）、./scripts/build-app.sh成功（/tmp/my_movie-layout-build.log）、git diff --check成功。最新 dist/MV Studio.app を生成・署名済み。
- 変更ファイル: Sources/MVStudio/{App,PlacementEditor,LyricsEditor,ImageEditor}.swift、Tests/MVStudioTests/{AppLifecycleTests,ImageEditorTests}.swift、README.md、docs/{TIMELINE,IMAGE_TIMELINE}.md、AGENTS.md、PROGRESS.md。
- 未解決事項・実行中処理なし。最小サイズのAppKit描画で両モードを確認。次: 最新アプリを起動して編集する。

# 表示範囲の拡張（完了）

- 最終更新: 2026-11-09 JST
- 要件: 表示範囲を最大5分、または読み込んだ曲全体に指定可能にする。
- 方針: 固定範囲2〜300秒と「曲全体」の切替を共通タイムラインへ追加し、アプリ設定として保存。曲切替時は全体表示を新しい曲長へ追従。
- 状態: 固定2〜300秒・曲全体切替・保存/復元・曲長追従を実装済み。既存変更は保持。
- 整理: 表示範囲のUI同期をPlacementEditor.updateDisplayRangeへ集約。歌詞/画像の目盛り間隔はTimelineGeometry.tickIntervalへ共通化し、幅に応じて調整。
- 変更: TimelineDisplaySettings/PlacementEditor/App/TimelineGeometry/TimelineView、TimelineDisplaySettingsTests、README・設計書・AGENTS。
- 検証: 制限環境では全30件中、既存のペーストボード/メディアサービス依存2件のみ失敗。新規テスト成功。権限付き全テストは成功、ログ /tmp/my_movie-range-test-final.log。
- 最終検証: 全30テスト成功（/tmp/my_movie-range-test-final.log）、git diff --check成功。./scripts/build-app.sh成功（/tmp/my_movie-range-build-final.log）、最新dist/MV Studio.app生成・署名済み。制限環境のdsymutil失敗は権限付き実行で解消。
- 未解決障害・実行中処理なし。実GUI手動確認は未実施、AppKit自動テストで操作を検証。
- 次: 最新appを再起動し、「表示範囲」スライダーまたは「曲全体」を使用する。

# 作業進捗

## Undo/Redo実装（完了）

- 最終更新: 2026-11-09 01:03 JST
- 要件: 歌詞・画像・共通設定の編集をUndo/Redo可能にする。
- 方針: 共通のモデルスナップショット履歴、入力/マウス操作のグループ化、復元時の選択・UI・プレビュー同期と自動保存。音声/プロジェクト切替成功時は履歴をリセットする。
- 状態: EditHistory/App/StudioWindow/両Editorへ実装、README/設計/AGENTS更新。新規UndoTests 3件成功（/tmp/my_movie-undo-focused.log）。歌詞入力のグループ化、画像素材削除/置換/配置移動、スライダー、IME、保存失敗時の履歴維持、実JSON再読込を検証。
- 初回全26テストでは既存のメディアサービス/ペーストボード制限による2件失敗（/tmp/my_movie-undo-test.log）。権限のある環境で最終全テストを実行する。
- 整理フェーズ: 履歴を値型スナップショットとpast/futureへ集約。入力とマウス操作の境界を分離し、標準入力Undoとの二重管理を回避。削除復元後の選択/画像段、非同期素材確認の世代管理、起動直後の初期履歴を整理。
- 検証: 全29テスト成功（/tmp/my_movie-undo-final-test.log）。追加の管理画面テストは画像タブを表示してから開く手順へ修正済み。画像段選択の最終整理後も全29テスト成功、app生成済み。
- 最終検証: 全29テスト成功（/tmp/my_movie-undo-final-test.log）。./scripts/build-app.sh成功（/tmp/my_movie-undo-build.log）、最新dist/MV Studio.app生成・ローカル署名済み。git diff --check成功。
- 変更ファイル: Sources/MVStudio/EditHistory.swift、App.swift、StudioWindow.swift、LyricsEditor.swift、ImageEditor.swift、Scene.swift、Tests/MVStudioTests/UndoTests.swift、README.md、docs/TIMELINE.md、docs/IMAGE_TIMELINE.md、docs/ARCHITECTURE.md、AGENTS.md、PROGRESS.md。
- 制約: 履歴はメモリ内、音声/プロジェクト読込成功時にリセット。外部ファイルの変更/動画出力/表示操作は対象外。IME変換中と処理中はUndoを実行しない。実GUI手動検証は未実施、AppKitイベントと実保存の自動テストで検証。
- 次: 最新appを再起動して編集メニューまたは⌘Z/⇧⌘Zを利用する。実行中処理・未解決障害なし。

## Undo対応のコード監査（完了）

- 最終更新: 2026-11-09 00:54 JST
- 要件: すべての編集操作がUndo可能かコードで確認。実装変更は対象外。
- 結果: プロジェクト編集用Undo/Redoは未実装。Sources/Tests全体にundoManager/registerUndo/Undo/Redo/履歴実装・テストなし。編集メニューはカット/コピー/ペースト/全選択のみ。
- 確認範囲: 歌詞の追加/削除/本文/時刻/連結/ドラッグ/縁取り、画像の追加（ボタン/ドロップ/管理）/配置削除/時刻/段移動/トリム/拍拡大/個別差替/素材置換/素材削除/欠損復旧、BPM/拍開始/スペクトラム、音声・プロジェクト切替。各確定経路はモデル更新→自動保存で逆操作登録なし。
- 本文NSTextViewのallowsUndo有効化なし。数値欄のfield editorに標準の局所的な入力Undoがあっても、確定済みプロジェクト編集全体のUndoにはならない。実GUIでの標準入力挙動は未検証。
- Escはドラッグ中の仮変更取消のみ。mouseUpで確定した変更のUndoには対応しない。選択/シーク/表示範囲/タブは作品データの編集と区別。
- 変更ファイル: PROGRESS.md、AGENTS.md（知見）。アプリコードは変更なし。既存差分は保持。
- 検証: 静的な呼出経路調査、Sources/Tests全体検索、git diff --check。テスト・app再生成はコード変更なしのため実施しない。
- 未解決: Undo機能自体は未実装。次: 実装依頼があれば共通履歴、操作単位のグループ化、Undo/Redo後のUI同期・自動保存、入力フォーカス/非同期読込/プロジェクト切替の境界と回帰テストを設計する。実行中処理なし。

- 最終更新: 2026-11-09 00:55 JST
- 今回の作業: 画像クリップのレイヤー間ドラッグ移動完了。全26テスト成功、最新app生成済み。
- 直前の完了: 画像3レイヤー/配置タブ/歌詞ゴースト/画像ドロップ/画像管理を実装完了。最終全25テスト成功、最新app生成済み。
- 直前の完了: 画像ドロップと画像管理画面（削除/置換/欠損復旧）の設計追加完了。文書のみ更新、未実装。
- 直前の完了: 画像3レイヤー/配置モード/歌詞ゴーストの設計完了。文書のみ更新、実装は未着手。
- 直前の完了: 1080p（1920×1080）動画出力完了。全18テスト成功、最新app生成済み。
- 直前の完了: Command+Spaceへの変更完了。関連17テスト成功、最新app生成済み。
- 直前の完了: 入力中のControl+Space再生切替を実装完了。関連17テスト成功、最新app生成済み。
- 直前の完了事項: 拡大タイムライン表示範囲の保存/復元完了。関連17テスト成功、最新app生成済み。
- 直前の完了: 非入力時Spaceで再生/停止、入力時Escでフォーカス解除を実装完了。関連16テスト成功、最新app生成済み。
- 直前の作業: 現在位置を開始/終了にする2ボタン削除完了。関連15テスト成功、最新app生成済み。
- 前回の作業: 16分音符スナップ完了。全17テスト成功、最新app生成済み。
- 現在の状態: 16分音符スナップ付きタイムラインで区間編集。現在位置から開始/終了を指定するボタンは削除済み。

## レイヤー間ドラッグ移動

- 要件: 画像クリップをレイヤー間で移動できること。
- TimelineView.swift: 本体を別行へドラッグすると、ImageTrack.updatingを使って開始/終了/演出を保持した段移動。同じ段なら従来の左右移動。端トリムは所属段を維持。
- 仮配置/移動先行のハイライト、衝突の赤枠/禁止カーソル、衝突/行外では原状復帰、Esc取消、mouseUp最終位置の再評価を追加。
- 整理フェーズ: 段移動の検証は既存モデル操作に集約し、仮状態と確定を分離。無効位置で直前の有効候補を誤保存しないようdraftを原状復帰する。README/設計/AGENTSも更新。
- ImageEditorTests.swiftにAppKitイベントの回帰テストを追加。段移動の時刻/演出保持、保存前プレビュー、衝突拒否、Esc/範囲外取消、端トリムを検証。全26テスト成功（/tmp/my_movie-layer-drag-test.log）。git diff --check成功。
- ./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my_movie-layer-drag-build.log）。実行中の処理/障害なし。次: app再起動後に画像クリップ本体を別の行へドラッグして段移動する。実GUIでの段移動は未検証、AppKitイベントの自動テストで確認済み。

## 画像タイムライン実装（完了）

- 承認済み設計を実装。ImageTrack.swift（3段/素材/配置/置換/削除/スナップ検証）、ImageAssetStore.swift（非同期・上限付き画像キャッシュ）、ImageEditor.swift、ImageAssetManager.swift、PlacementEditor.swiftを追加。
- 共通TimelineView.swiftへ歌詞/画像モード、歌詞ゴースト、3段ドラッグ/端トリム、外部ファイルドロップを接続。LyricSnapGridをTimelineSnapGridへ改名。
- ProjectFile version 3、単一image/pulse経路を除去。画像ごとの拍拡大、共通SceneRenderer、VideoExporterの各フレームの有効画像読込、AppのUI/保存/プレビューへ接続。
- 新規ImageTrackTests/ImageEditorTestsを追加し全25テスト成功（/tmp/my_movie-images-test-full.log）。素材置換/欠損復旧/未配置保持/衝突拒否/ドロップ座標/IME等既存操作/タブ不正入力拒否を検証。実MP4で上段画像の表示区間・1080p/30fps・音声/歌詞・画像ゼロ出力を確認。
- 整理: 単一画像/pulse経路を除去、非同期処理の世代確認、素材キャッシュ/プレビュー照合キー/入力終了の責務を整理。README/設計書/AGENTSを現仕様へ更新。プログラムによる画面PNGを目視確認（/tmp/my_movie-images-app.png、-editor.png、-manager.png、-timeline.png）。
- 初回リリースapp生成成功（/tmp/my_movie-images-release.log）。別bundle IDの/tmp/MV Images Check.appで合成素材のv3プロジェクトを起動し、画像3段/歌詞ゴースト/画像管理のサムネイル・使用箇所/歌詞タブ切替をCUAで確認、検証用アプリ終了済み。
- 最終整理: アクセシビリティのモード表記と削除素材のサムネイル解放を追加。最終全25テスト成功（/tmp/my_movie-images-test-final.log）、BPM変更で既存配置が変わらないことも確認。git diff --checkと文書リンク確認成功。
- AppKitのdraggingEntered→prepareForDragOperation→performDragOperation経路もテスト済み。最終全25テスト成功（/tmp/my_movie-images-test-final.log）。./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my_movie-images-release-final.log）。git diff --check成功。
- 実行中の処理/障害なし。次: 最新appを再起動し、音声読込→画像・演出タブ→画像配置/画像管理を利用する。保存形式はversion 3、version 2からの自動移行なし。大規模な素材数/長時間動画の性能は未計測。

## 画像ドロップと画像管理の追加設計

- ユーザー要件: ボタンに加えて「画像・演出」タイムラインへのドロップで読込。管理画面で画像を削除/置換し、欠損画像も置換できること。
- docs/IMAGE_TIMELINE.mdに外部ファイルドロップ（行/横座標から配置、16分音符スナップ、読込と配置の一括確定）と画像管理画面（一覧/使用箇所/未配置登録/削除/置換/欠損復旧）を追加。
- 管理画面の素材置換は全使用クリップへ反映、配置インスペクターの差替は選択クリップのみ。使用中素材削除は関連配置の削除確認を行い、元ファイルは残す。
- 整理フェーズ: 未参照素材の自動整理案を廃止し、未配置素材を保存/復元する設計へ統一。素材削除/配置削除、全体置換/個別差替、登録済み素材への統合、非同期キャッシュの世代管理を区別。実装対象と受入条件も更新。
- README/docs/TIMELINE.md/docs/ARCHITECTURE.mdからの概要参照とAGENTS.mdの知見を更新。
- git diff --check成功、文書のローカルリンク存在確認成功。文書のみの変更のためテスト再実行・app再生成は不要。実行中処理/障害なし。
- 次: 実装指示後はImageTrackの素材登録/削除/置換と配置の一括変更を先に実装し、共通読込経路へボタン・ドロップ・管理画面を接続する。

## 画像レイヤーと配置モードの設計

- ユーザー要件: 「歌詞」「画像・演出」のタブ切替、画像最大3レイヤー、使用画像/開始/終了の指定、画像編集時に歌詞を背面の薄いゴーストとして表示。
- docs/IMAGE_TIMELINE.mdを新規作成。ユーザー指定と提案を区別し、3段それぞれの複数クリップ、同段重なり禁止/別段重なり許可、上段ほど前面、読取専用ゴースト、共通時間軸、選択/入力/ドラッグ中のモード切替を具体化。
- 配置/移動/端トリム/段移動/16分音符スナップ、既存拍拡大のクリップ単位設定、素材管理、欠損時対応、version 3、プレビュー/1080p出力、変更ファイル、実装順と受入条件を記載。
- 整理フェーズ: 今回の初期範囲と将来演出を分離。単一画像経路の廃止方針、歌詞連結を画像へ持ち込まない責務分担、ゴーストの表示/ヒットテスト、モード切替と映像合成の独立性を確認。
- README.md、docs/TIMELINE.md、docs/ARCHITECTURE.mdから新設計を参照。AGENTS.mdに未実装であることと要件/提案の区別を追記。
- git diff --check成功、変更文書のローカルリンクの存在確認成功。コード変更なしのためテスト再実行・app再生成は不要。既存コード変更は前回までの作業として保持。
- 実行中処理・障害なし。次の具体手順: 実装指示があればImageTrackのモデル/検証/保存から開始し、共通描画→タブ/タイムライン→ゴーストの順で接続する。各段階で検証/整理し、最終app生成。

## 1080p動画出力

- 要件: 1920×1080（1080p）で動画を書き出せるようにする。
- VideoExporter.swiftの出力を1920×1080/30fpsへ統一。映像生成時の目標ビットレートを12Mbpsへ設定。音声結合/共通描画は既存経路を利用。
- 整理フェーズ: 出力幅・高さ・fps・ビットレートをVideoExporterの定数へ集約し、App.swiftのUI案内も同じ定数から生成。歌詞縁取りの720p基準は見た目の倍率基準として維持。
- StudioTests.swiftで実MP4の生成・再読込による1920×1080のフレーム/トラック、30fps、音声/長さ、歌詞縁取りを検証。全18テスト成功（/tmp/my_movie-1080p-test.log）。README/docs/ARCHITECTURE.md/AGENTS更新。git diff --check成功。
- ./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my_movie-1080p-build.log）。実行中の処理・障害なし。次: app再起動後に「MP4を書き出す」で1080p動画を生成する。実GUIからの書出しは未検証、出力処理は実動画で検証済み。

## Command+Spaceへの変更

- 要件: 入力中も使う再生切替をControl+SpaceからCommand+Spaceへ変更。
- StudioWindow.swiftの修飾キー条件/変数名、KeyboardTests.swift、README、AGENTSを現仕様へ統一。
- 整理フェーズ: 旧ショートカットの条件を残さず、通常Spaceとの共通処理とリピート抑制を維持。
- 関連17テスト成功（/tmp/my_movie-command-space-test.log、メディア出力は変更外のため除外）。git diff --check成功。
- ./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my_movie-command-space-build.log）。実行中の処理・障害なし。次: app再起動後にCommand+Spaceを利用。OS側が同じキーを消費する場合はOS側の割当変更が必要と案内済み。実GUIでのキー操作は未検証。

## 入力中のControl+Space再生切替

- 要件: 文字入力中でもControl+Spaceで再生・一時停止。
- StudioWindow.swiftでControlのみ併用したSpaceを入力判定より優先して扱う。既存の再生コールバックへ集約し、通常Space・Esc・モーダル時の処理を維持。
- 整理フェーズ: 修飾キー判定を一度にまとめ、通常SpaceとControl+Spaceの発火/長押し抑制を共通化。入力確定/フォーカス変更は行わない。
- KeyboardTests.swift更新: 日本語変換中の本文・選択・フォーカス保持、数値field editor保持、非入力時Control+Space、長押し抑制を検証。
- 関連17テスト成功（/tmp/my_movie-control-space-test.log、メディア出力は変更外のため除外）。README/AGENTS更新。git diff --check成功。
- ./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my_movie-control-space-build.log）。実行中の処理・障害なし。次: appを再起動して入力中のControl+Spaceを利用する。実GUIでのキー操作は未検証。

## 拡大タイムライン表示範囲の保存

- 要件: 拡大タイムラインの「表示範囲」値を設定として保存。
- UI設定のためプロジェクトではなくアプリ共通UserDefaultsへ保存。起動時に復元し、曲切替でも維持。
- TimelineDisplaySettings.swift追加: timelineVisibleSpanキー、2〜30秒、初期12秒。不正値は保存せず、読込時は初期値へ戻す。
- LyricsEditor.swift: visibleSpanと変更通知を追加しスライダー/ラベル/描画を同期。App.swiftで起動時復元・操作時保存を接続。LyricsTimelineView.swiftの初期値も共通化。
- 整理フェーズ: 範囲と初期値を専用型へ集約。復元とユーザー操作通知を分離し、復元時の不要な保存を抑制。
- TimelineDisplaySettingsTests.swiftで設定往復、UI復元、曲切替維持、復元時の通知抑制、不正値を検証。関連17テスト成功（/tmp/my_movie-display-settings-test.log、動画出力テストは変更外のため除外）。README/docs/TIMELINE.md/AGENTS更新。
- ./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my_movie-display-settings-build.log）。git diff --check成功。実行中の処理・未解決障害なし。次: app再起動後に表示範囲を変更し、次の起動でも同じ値で表示されることを利用する。実GUIでの再起動検証は未実施。

## Space再生切替とEsc入力終了

- 要件: 文字入力中以外はSpaceで再生/停止、文字入力中はEscで入力フォーカス解除。
- StudioWindow.swift追加、App.swiftのメインウィンドウに採用。再生ボタンと同じtogglePlayへ接続し、音声未読込/処理中の無効状態を共有。
- 入力中判定はeditable NSTextView（数値欄のfield editorも含む）。EscはunmarkText後にmakeFirstResponder(nil)で通常の入力終了・保存経路を使用。Space入力、シート/モーダル、修飾キー、既存タイムラインのEsc取消を維持。
- 整理フェーズ: キー処理をウィンドウに集約し、個々の入力欄/タイムラインへの重複実装やイベントモニターを不要とした。
- KeyboardTests.swift: 通常Space、長押し、本文への空白挿入、日本語変換中Esc、数値field editor解除、解除後Spaceを実イベントで検証。
- メディア出力以外の16テスト成功（/tmp/my_movie-keyboard-test.log）。README/AGENTS更新。git diff --check成功。
- ./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my_movie-keyboard-build.log）。実行中の処理・未解決の障害なし。次: appを再起動し、Space再生と入力欄でのEscを利用する。実音声を使ったGUIでのキー操作は未検証。

## 現在位置からの区間指定ボタンの削除

- ユーザー要件: タイムラインで調整できるため「現在位置を開始に」「現在位置を終了に」を削除。
- LyricsEditor.swiftから2ボタン・専用アクション・取込処理を削除。整理フェーズで不要なコンテナも廃止し、連結チェックを詳細欄へ直接配置。
- onCapturePlaybackTimeは新規追加とドラッグ開始の一時停止に必要なため保持。
- LyricsEditorTests.swiftの削除機能専用テストを除去し、LyricSnapTests.swiftは新規追加のスナップ検証へ整理。README、docs/TIMELINE.md、AGENTS.mdを現仕様へ更新。
- 動画出力以外の15テスト成功（/tmp/my_movie-remove-capture-test.log）。今回の変更に無関係なメディア出力テストは除外。git diff --check成功。
- ./scripts/build-app.sh成功、最新dist/MV Studio.app生成済み（/tmp/my_movie-remove-capture-build.log）。実行中の処理・未解決の障害なし。次の手順: appを再起動してタイムラインから区間を調整する。

## 16分音符スナップ（完了）

- 最終更新: 2026-11-08 23:42 JST。ユーザー要件: BPMに合わせ歌詞テロップの位置を16分音符単位に揃え、新規作成にも適用する。
- LyricSnapGrid.swiftを追加し、15/BPM秒・拍開始原点で最近傍/許容範囲内のグリッド点を計算。フレーム丸めを廃止。
- LyricsChaining.swift、LyricsTimelineView.swift、LyricsEditor.swift、App.swiftに接続。新規開始/終了、ドラッグ、現在位置取込、時刻入力に適用。BPM変更/復元を同期し、既存配置は保持。
- 連結追加は親の終了を維持。本体移動/後続追従の長さも保持。ドラッグは境界内の点へ制限し、点がない場合は反映しない。
- 整理フェーズ: グリッド計算を専用型へ集約、入力欄の編集中の表示維持と編集終了時の確定時刻表示を分離。README、docs/TIMELINE.md、AGENTS.mdを更新。
- LyricSnapTests.swiftで非整数BPM・非ゼロ拍開始・新規/連結/ドラッグ/曲末/UI取込を検証。TimelineTests.swiftの最小長期待値をスナップ仕様へ更新。
- 全17テスト成功: /tmp/my_movie-snap-test-full.log。制限環境の動画出力失敗は権限のある実行で解消。
- ./scripts/build-app.sh成功: /tmp/my_movie-snap-release.log。制限環境のdsymutil失敗は権限のある実行で解消。最新dist/MV Studio.app生成済み。git diff --check成功。
- 実行中の処理なし。今回の実音声によるGUI操作は未検証。次の手順: 最新appを再起動し、BPM/拍開始を設定して新規追加と端ドラッグを確認する。

## 目的・ユーザーの要件

- Swift＋AppKitで画像と音声からMVを作るツールを実装する。
- 拍に同期したアニメーションと帯域ごとの可視化を簡単に利用できること。
- 今回は設計を基に機能を絞ったツールを作成する。
- コード修正後は追加指示なしで起動用appを生成する。

## 拡大タイムラインとドラッグ編集

- 要件: 既存シークバーとは別に、再生位置近くを拡大し、テロップの開始/終了と現在位置を表示、マウスドラッグで調整する。
- `TimelineGeometry.swift`: 再生位置中心の表示範囲、曲頭/曲末制限、座標/時間変換、ミリ秒の時刻ラベル。
- `LyricsTimelineView.swift`: ピンクの再生ヘッド、テロップ区間・連結表示、選択、本体移動/左右端トリム、空白/目盛りでのシーク、ドラッグ中の座標固定とプレビュー、mouseUp確定、Esc取消。
- `LyricsChaining.swift`: dragging操作を追加。1/30秒単位、曲頭/曲末/隣の独立区間/最小長で制限し、後続の連結列を追従。開始端変更は終了固定、本体移動は長さ固定。
- `LyricsEditor.swift`, `App.swift`: 2〜30秒の表示範囲調整（初期12秒）、一覧/本文と選択を同期、仮描画と保存の分離、終了前の仮編集取消。既存全曲シークバーは残す。
- 整理フェーズ: 座標計算・モデル編集・NSView入力/描画を分離。確定操作は既存の検証/自動保存経路へ集約し、書出しコードは共通モデルを引き続き利用。
- `TimelineTests.swift`: 座標往復と範囲追従、連結移動、両端トリムと境界制限、実AppKitイベントによるドラッグ中の仮反映/一度の確定/Esc取消を検証。
- 全14テスト成功（`/tmp/my_movie-timeline-test.log`）。描画画像 `/tmp/my_movie-timeline-preview.png` を目視確認。
- releaseビルド成功（`/tmp/my_movie-timeline-release.log`）。`dist/MV Studio.app`更新済み。`git diff --check`成功。
- 別bundle IDの `/tmp/MV Timeline Check.app` を起動し、全体UIでシークバーと拡大タイムラインが別表示されることを確認。GUI操作中にユーザー操作による状態変更を検知したため、それ以上の操作は停止。ドラッグ自体は自動テストで検証。
- 実行中のビルド/テストなし。波形、拍スナップ、Undo、ドラッグ中の自動スクロールは未実装。

## テロップの連結追加・追従

- 要件: 再生位置がテロップに重なる場合は末尾に連結して追加し、直前の位置変更に追従。空白なら再生位置から独立して追加。
- `Lyrics.swift`: optional predecessorIDを保存し、直前のID/終了との一致を検証。
- `LyricsChaining.swift`: 連結列末尾への追加、開始移動/終了変更時の長さを保った後続追従、連結ON/OFF、削除時の直後独立化。独立クリップとの重なりや曲末超過は反映前に拒否。
- `LyricsEditor.swift`: 連結チェックと一覧の↳表示。追加時は音声の現在位置を取得し、新規歌詞へシーク。開始の直接変更は連結解除と長さ維持移動。入力精度を保つ時刻表示へ変更。
- `LyricsChainingTests.swift`: 多段追従、空白/区間境界での独立追加、切断・再連結、削除、衝突/曲末超過、不正参照、保存復元後の追従。既存UIテストも開始移動の仕様に更新。
- 整理フェーズで連結ルールをUIからモデル操作へ分離し、一括検証・反映に統一。README、設計、AGENTSを更新。
- 全11テスト成功（`/tmp/my_movie-chain-test.log`）。releaseビルド成功（`/tmp/my_movie-chain-release.log`）。`dist/MV Studio.app`更新済み。`git diff --check`成功。実行中の処理なし。
- GUIでの実音声を使った連結操作は今回未検証。

## 終了時クラッシュの修正

- ユーザー添付レポート: 最後のウィンドウを閉じた後、applicationShouldTerminate内のmakeFirstResponderでEXC_BAD_ACCESS。NSWindowの自動解放とSwift側の所有の競合を確認。
- `App.swift`: isReleasedWhenClosed=falseを設定。NSWindowDelegateで閉じる前に保存/処理中チェック。共通prepareToCloseへ集約し、SceneSettingsのUI読取と保存を分離。終了時はタイマー無効化・音声停止。テスト用にProjectStorageを注入可能とし、ユーザーの復元設定とテストを分離。
- `AppLifecycleTests.swift`: 実ウィンドウを閉じautoreleasepool後に保持を確認し、終了判定を呼ぶ回帰テストを追加。
- 全9テスト成功（`/tmp/my_movie-exit-test.log`）。releaseビルド成功（`/tmp/my_movie-exit-release.log`）。`dist/MV Studio.app`更新済み。
- 別bundle IDの `/tmp/MV Exit Check.app` をCUAで起動・閉じるボタンで終了し、プロセス消失を確認。検証後のDiagnosticReportsに新規MVStudioクラッシュなし（最新はユーザー報告時の21:36:51）。既存ユーザーアプリは操作していない。
- 整理フェーズで終了前の状態確認を共通化し、二重の明示的保存を除去。`git diff --check`成功。実行中のテスト/ビルドなし。

## 歌詞の自動反映

- ユーザー要件: 「歌詞を適用」を押さず編集を反映する。
- `LyricsEditor.swift`: 適用ボタンを削除。本文・開始/終了のdelegate通知から検証・即時反映・自動保存を実行。IME変換中は保留。確定モデル更新時に本文/時刻欄を書き換えず、カーソルと入力文字列を維持。
- `Lyrics.swift`: 全文削除を反映できるよう空本文を許可。区間検証は維持。
- `LyricsEditorTests.swift`: 自動反映・全文削除・カーソル維持・時刻空欄からの復帰・IME変換保留を追加検証。
- 整理フェーズ: 現在位置取込と自動反映を同じ検証経路へ集約。同内容の保存通知を抑制し、無効入力から元の値に戻した際のエラー表示も解除。
- 全8テスト成功（`/tmp/my_movie-auto-lyrics-test.log`）。最終整理後の編集テスト2件も成功（`/tmp/my_movie-auto-lyrics-final-test.log`）。最新版appビルドログは `/tmp/my_movie-auto-lyrics-release.log`。
- README、設計書、AGENTSを更新。`git diff --check`を確認。GUIでの実入力は今回未検証。

## 再生位置からの区間指定

- 要件: テロップ表示の開始・終了を現在の再生位置から指定可能にする。
- `LyricsEditor.swift`: 「現在位置を開始に」「現在位置を終了に」を追加。選択した歌詞へ編集欄の本文・区間とともに即時適用し、既存の検証/保存コールバックを利用。不正区間は保存しない。
- `App.swift`: ボタン押下時に音声を一時停止し、AVAudioPlayerの現在位置を取得してプレビューと再生ヘッドを同期。
- 整理フェーズ: 開始/終了の取込処理を共通化。一覧の確定時再選択とユーザー選択を分離し、適用時に開始へ戻る意図しないシークを解消。
- `LyricsEditorTests.swift`: 開始/終了設定、即時変更通知、逆転/曲末超過の拒否、編集中無効状態、確定時にシークしないことを検証。
- README、タイムライン設計、AGENTSを更新。テスト7件成功（`/tmp/my_movie-capture-test.log`）、releaseビルド成功（`/tmp/my_movie-capture-release.log`）。`git diff --check`成功。
- 最新 `dist/MV Studio.app` を生成。実行中のビルド/テストなし。今回の追加ボタンはAppKitコントローラのテストで確認し、GUIでの実音声の再生操作は未検証。

## 歌詞・縁取りの実装

- 要件: 歌詞テロップに縁取りを設定できること。既存コードには歌詞実装がなかったため、開始/終了秒と本文を編集する最小の歌詞一覧も追加。
- `Lyrics.swift`: 区間モデル/検証、全歌詞共通の縁取り色・太さ0〜12px、Core Textによるストローク→白本文の共通描画。
- `LyricsEditor.swift`: 歌詞追加/削除、選択・シーク、本文/時刻の適用、縁取り色・太さの即時変更。
- `App.swift`, `Scene.swift`, `VideoExporter.swift`: UIと共通描画・出力・自動保存を接続。スペクトラムOFFでも歌詞を表示。別音声へ新規切替時に歌詞をリセット。
- `ProjectFile.swift`: version 2でlyricsを保存・検証。旧形式はエラー表示し、ユーザーが選択した場合のみバックアップして新規作成。
- `LyricsTests.swift`, `StudioTests.swift`: 区間/設定検証、縁取り色・太さのピクセル比較、0で無効、保存往復、MP4再読込で緑の縁取りを検証。
- 整理フェーズで歌詞編集UIとモデル/描画を別ファイルへ分離。描画の状態を保存・復元し、背景/スペクトラム/歌詞の責務を独立。README・設計・AGENTSを現仕様へ更新。
- テスト6件成功: `/tmp/my_movie-outline-test.log`。描画画像 `/tmp/my_movie-outline-preview.png` を目視確認。
- リリースビルド成功: `/tmp/my_movie-outline-release.log`。`dist/MV Studio.app`更新済み。
- 別bundle IDの `/tmp/MV Outline Check.app` で初期UIを確認。既存のユーザーアプリは終了させていない。GUIでの素材選択からの一連の操作は未検証。
- `git diff --check`成功。実行中のビルド/テストなし。

## 作業指示の更新

- `AGENTS.md` に、コード修正・検証・整理後は `./scripts/build-app.sh` で最新appを生成し、成功を確認するルールを追加。
- 文書のみの変更は再生成対象外とし、失敗時の記録・報告も明記。既存の検証・整理ルールとの重複と整合性を確認。
- 今回は指示文書のみの変更のためビルドは実行しない。`git diff --check` で検証。

## タイムライン設計の完了事項

- ユーザー要件: タイムラインを設計し、初期段階では歌詞テロップ用の文字を並べられるようにする。
- `docs/TIMELINE.md`: 歌詞1トラック/区間クリップ、UI、時間精度、重なり制約、スナップ、編集コマンド/Undo、自動保存、Core Text描画、既存プレビュー/出力への接続、変更ファイル、実装順、検証計画を作成。
- README・全体設計・AGENTSに参照と要件を反映。
- 整理フェーズで永続モデルと一時編集状態、確定と仮編集、初期機能と将来拡張を分離。音声切替、プロジェクトversion、文字の重なり、既存レンダラーの早期returnを確認し設計に反映。
- 文書のみの変更。コードテストは再実行せず、参照先の存在と `git diff --check` を確認。

## 自動保存の追加要件と完了事項

- 音声読込フォルダへの自動保存と、次回起動時の自動復元を実装。
- `ProjectFile.swift`: バージョン付きJSON、素材参照、設定検証、atomic保存、最後に保存したURLの記録を分離。
- `App.swift`: 音声読込・画像変更・設定確定・終了時の保存。起動時と同じ音声の再選択時に復元。画像欠損時は参照を保持して再選択可能、音声/JSON読込失敗時は既存プロジェクトを上書きしない。
- `Scene.swift`: 設定をCodable化。README/設計書も現仕様へ更新。
- `ProjectStorageTests.swift`: 設定復元、次回起動参照、同一フォルダ移動、外部画像参照、上書き、無効設定/保存失敗/壊れたJSONを検証。
- 整理フェーズで永続化をUIから分離し、音声選択と起動復元を共通の読込処理へ集約。
- 全4テスト成功（`/tmp/my_movie-project-test.log`）。更新アプリのreleaseビルド成功（`/tmp/my_movie-project-release.log`）。`git diff --check`成功。GUI上での再起動往復は未実施。

## 基本実装の完了事項・変更したファイル

- `Package.swift`: macOS 14以降の実行可能アプリとテスト。Swift 6ツール、Swift 5言語モード。
- `Sources/MVStudio/App.swift`, `Entry.swift`: AppKit UI、画像/音声選択、音声再生、シーク、BPM/開始位置/強さ調整、帯域表示ON/OFF、進捗・キャンセル。
- `Sources/MVStudio/AudioAnalyzer.swift`: 2048点DFT、32対数帯域、ステレオパワー平均、平滑化、バックグラウンド解析。
- `Sources/MVStudio/Scene.swift`: 時刻ベースの拍パルス、帯域補間、共通Core Graphics描画。
- `Sources/MVStudio/VideoExporter.swift`: 720p/30fps H.264生成、元音声とのMP4結合、キャンセル、一時出力から保存先への確定。
- `Tests/MVStudioTests/StudioTests.swift`: DSP、時刻評価、音声付き出力の検証。
- `scripts/build-app.sh`: releaseビルド・appパッケージ化・ローカル署名。`dist/MV Studio.app` を生成。
- README、設計書、AGENTS、gitignoreを実装に合わせて更新。
- 整理フェーズでUI・解析・描画・書出しの責務を分離し、プレビューと出力の重複を共通描画へ集約。進捗クロージャの参照も整理。

## 検証内容・結果

- Xcode 27.2 / Swift 6.4.2でdebug/releaseビルド。
- XCTest 3件成功: 拍/開始位置・補間、無音、逆相ステレオ1kHz検出、音声付きMP4の生成・トラック/長さ/映像フレームの読込。
- 制限環境ではエンコード失敗。権限のある実行環境で成功を確認。
- CUAで実際のアプリ起動と初期画面を確認。素材選択・BPM・開始位置・強さ・スペクトラム・再生・書出しの表示と初期有効状態を確認。
- `git diff --check` 成功。
- ログ: `/tmp/my_movie-test-final.log`（3件成功）、`/tmp/my_movie-release.log`（最終ビルド）。

## 未解決事項・制約

- トランジェント検出、BPM自動推定、複数画像、Undoは未実装。保存は素材参照方式で、素材同梱は未実装。
- 実曲を使ったGUIでの一連の操作、長時間素材の性能、厳密な音画同期・色差の計測は未実施。
- アプリはローカル署名。配布用の公証は未実施。
- Core GraphicsとAVAudioPlayerで最小構成を採用。Metalと文書ベース構成は今後の目標設計。

## 次に実行する具体的な手順

- 更新した `dist/MV Studio.app` を再起動し、全曲シークバーで位置を合わせ、拡大タイムラインの本体・端をドラッグしてタイミングを調整する。
- tickモデル、Undo、枠超過警告は今後の実装対象。現状の本文は枠に入り切らない場合に末尾が表示されないため、短いフレーズを使う。
- 旧version 1プロジェクトの設定自動移行は未対応。新規作成時の別名バックアップを利用する。
