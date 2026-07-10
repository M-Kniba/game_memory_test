[_tb_system_call storage=system/_scene1.ks]

*start

[tb_ptext_hide  time="1000"  ]
[tb_start_tyrano_code]
[fadeinbgm storage="時計図書館.mp3" volume="25" time="1000"]
[_tb_end_tyrano_code]

[mask_off  time="1000"  effect="fadeOut"  ]
[bg  storage="20260710135818.png"  time="1000"  ]
[iscript]
window.game = {
status: "normal",
all_check: 0,
bed_check: 0,
desk_check: 0,
book_check: 0,
closet_check: 0,
pc_check: 0,
phone_check: 0,
wallet_check: 0,
trash_can_check: 0,
clock_check: 0,
calendar_check: 0
};
[endscript]

[tb_show_message_window  ]
[tb_start_text mode=1 ]
「目が覚めるとベッドの上にいた。」[p]
「部屋に見覚えはない。」[p]
「それどころか、記憶もない。」[p]
「ここはどこだ。」[p]
「じぶんは、いったいだれなんだ。」[p]
[_tb_end_text]

[tb_hide_message_window  ]
[tb_ptext_show  x="18"  y="29"  size="30"  color="0xffffff"  time="1000"  text="【目標】部屋を調べて情報を集める。"  anim="false"  face="undefined"  edge="0x000000"  shadow="undefined"  ]
*common

[glink  color="black"  storage="scene1.ks"  size="20"  x="268"  y="474"  width=""  height=""  text="ベッド"  _clickable_img=""  target="*bed"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  x="570"  y="333"  width=""  height=""  text="本棚"  _clickable_img=""  target="*bookshelf"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="机"  x="1038"  y="517"  width=""  height=""  _clickable_img=""  target="*desk"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="クローゼット"  x="739"  y="278"  width=""  height=""  _clickable_img=""  target="*closet"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="パソコン"  x="969"  y="431"  width=""  height=""  _clickable_img=""  target="*pc"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="スマホ"  x="512"  y="511"  width=""  height=""  _clickable_img=""  target="*phone"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="財布"  x="111"  y="590"  width=""  height=""  _clickable_img=""  target="*wallet"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="ゴミ箱"  x="710"  y="574"  width=""  height=""  _clickable_img=""  target="*trash_can"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="時計"  x="330"  y="187"  width=""  height=""  _clickable_img=""  target="*clock"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="カレンダー"  x="369"  y="341"  width=""  height=""  _clickable_img=""  target="*calendar"  ]
[iscript]
window.game.allChecked =
game.bed_check > 0 &&
game.desk_check > 0 &&
game.book_check > 0 &&
game.closet_check > 0 &&
game.pc_check > 0 &&
game.phone_check > 0 &&
game.wallet_check > 0 &&
game.trash_can_check > 0 &&
game.clock_check > 0 &&
game.calendar_check > 0;
[endscript]

[tb_start_tyrano_code]
[if exp="window.game.allChecked"]
[_tb_end_tyrano_code]

[tb_ptext_hide  time="100"  ]
[glink  color="btn_30_black"  storage="scene1.ks"  size="30"  text="自分が何者なのか考える"  target="*redefinition"  x="23"  y="23"  width=""  height=""  _clickable_img=""  ]
[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[s  ]
*bed

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.bed_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ちゃんと眠っていたみたいだ。」[p]
「毎日ここで目を覚ましていた。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「シーツが少し乱れてる。」[p]
「寝相は昔から良くなかった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ライブの前日は興奮して眠れなかった。」[p]
「譜面を見ながら寝ちゃったこともあった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「試験前日は結局寝落ちしたんだ。」[p]
「寝不足で一限はきつかった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「休日くらいは昼まで寝たいんだよな。」[p]
「目覚ましを止めた記憶だけはある。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「デバッグしてたら朝になってた。」[p]
「ベッドで寝た記憶があんまりない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「明日のアポを考えてたら寝付けなかった。」[p]
「出張の日はいつも早起きだった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「閉店後に帰ると、ベッドに倒れ込むだけだった。」[p]
「休みの日は夕方まで寝てたな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「実験結果が気になって眠れなかった。」[p]
「仮眠だけ取って研究室へ戻ることも多かった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.bed_check++;
game.status = "normal";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*bookshelf

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.book_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「本がたくさん並んでいる。」[p]
「読み返した跡がある本も多い。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「楽譜も置いてある。」[p]
「好きで集めていたんだろう。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「この楽譜、何十回も弾いた。」[p]
「難しいフレーズも、今なら指が覚えてる。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「試験前になると、この参考書ばかり開いてた。」[p]
「付箋を貼る場所まで決めてたんだ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「仕事で必要な本は一通り揃えた。」[p]
「休日も勉強ばっかりだったな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「分厚い技術書ばかり買ってた。」[p]
「読むだけで一日終わることもあった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「商談の本は何冊も読んだ。」[p]
「話し方って本当に大事なんだ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「新メニューが出るたび、家でも勉強してた。」[p]
「接客って意外と覚えることが多いんだ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「必要な論文は全部印刷して読んでた。」[p]
「引用したページまで覚えてる。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]

[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.book_check++;
game.status = "musician";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*desk

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.desk_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ノートと筆記具が置かれている。」[p]
「そうだ。毎日ここに座っていた。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「几帳面に整理されてるな。」[p]
「勉強机って、こんな感じだった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「新しいコード進行を考える時は、いつもここに座ってた。」[p]
「ライブ前は歌詞を机いっぱいに広げてた。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「試験前は毎日ここで勉強していた。」[p]
「この問題、最後まで苦手だった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「資料作りはいつもここだった。」[p]
「帰宅してからも仕事してたんだよな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「デバッグ中はこの机から動けなかった。」[p]
「付箋だらけになるのもいつものことだ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「訪問先の資料はここで準備してた。」[p]
「忘れ物がないか毎朝確認してた。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「シフト表を見ながら予定を組んでた。」[p]
「休み希望は毎月悩むんだよな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「論文を読む日はずっとここだった。」[p]
「考えがまとまるまで机を離れなかった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.desk_check++;
game.status = "student";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*closet

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.closet_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「スーツと私服が掛けられている。」[p]
「きちんと整理されてるな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「どれも無難な服ばかりだ。」[p]
「毎日ここから服を選んでいた。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ライブの日はこの服を着てた。」[p]
「ステージ衣装ってほど派手じゃないけど、気に入ってた。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「就活用のスーツだ。」[p]
「説明会のたびに着ていった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「このスーツ、着慣れてる。」[p]
「そろそろクリーニングに出さないとな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「客先に行く日はスーツだった。」[p]
「普段は私服で仕事できたんだけどな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「営業は第一印象が大事だからな。」[p]
「シャツのシワだけは気を付けてた。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「制服はこの辺に掛けてた。」[p]
「出勤前はいつもここで着替えてた。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「白衣の下はいつもこんな服だった。」[p]
「動きやすいのが一番なんだ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.closet_check++;
game.status = "worker";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*pc

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.pc_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ロックが掛かっている。」[p]
「パスワードが思い出せない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「仕事にも趣味にも使っていた気がする。」[p]
「中を見れば何か分かるかもしれないが……。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「新曲のデモ、昨日の続きから作ろうかな。」[p]
「録音データも確認しないとな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「レポートの提出が今日までだった。」[p]
「教授にメールもしないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「朝一番でメールを確認するのが日課だった。」[p]
「今日も会議がいくつか入ってたな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「昨日のバグ、原因は分かってる。」[p]
「修正したらレビューに出そう。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「提案書は昨日のうちに仕上げた。」[p]
「次の商談までに資料を見直そう。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「来月のシフト、公開されてるかな。」[p]
「休み希望も入力しないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「解析結果が出てる頃だ。」[p]
「仮説と一致してるといいんだけど。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.pc_check++;
game.status = "programmer";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*phone

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.phone_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ロックが掛かっている。」[p]
「パスワードが思い出せない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「毎日何度も触っていた。」[p]
「誰かと連絡を取っていたはずだ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……通知が来てる。」[p]
「ライブハウスからの連絡か。」[p]
「集合時間、確認しないとな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……通知が来てる。」[p]
「グループ課題の連絡か。」[p]
「返信が遅いと怒られるんだよな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……通知が来てる。」[p]
「会社からの着信か。」[p]
「あとで折り返さないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「そういえばチャットに返信しないと。」[p]
「レビュー待たせちゃってるな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……通知が来てる。」[p]
「お客さんから返信か。」[p]
「次のアポを決めよう。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……通知が来てる。」[p]
「店長からシフト変更の連絡か。」[p]
「また人手不足なんだな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……通知が来てる。」[p]
「共同研究の先生からメッセージか。」[p]
「結果を共有しないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.phone_check++;
game.status = "salesman";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*wallet

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.wallet_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「財布だ。」[p]
「現金は入っているけど、身分証だけ見当たらない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「何度見ても身分証はない。」[p]
「自分が誰なのか証明できない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「音楽スタジオのメンバーズカード、持ってたはずなんだけど。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「学生証、どこにしまったんだっけ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「社員証は財布に入れないか。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「身分を証明できるものが何もない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「名刺は財布に入れないよな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「従業員証って財布に入れてたっけ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「研究所の入館証は財布じゃなかったか。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.wallet_check++;
game.status = "normal";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*trash_can

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.trash_can_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「中は空っぽだ。」[p]
「昨日ゴミを捨てた……わけじゃないよな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「やっぱり何も入っていない。」[p]
「生活していた部屋とは思えないほど綺麗だ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「切れた弦の一本も落ちてない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「使い終わったプリントくらいありそうなのに。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「丸めて捨てた資料はどこだ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「書き殴ったメモくらい残ってるはずなのに。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「いらなくなった商談資料を捨てた覚えがあるんだけど。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「レシートも割り箸も何もない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「……あれ。」[p]
「失敗した実験メモを捨てたはずなんだけど。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.trash_can_check++;
game.status = "normal";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*clock

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.clock_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「時計は動いている。」[p]
「今、何時なんだろう。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「秒針の音だけが部屋に響いている。」[p]
「時間だけはちゃんと進んでる。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「リハーサルまであと少しだ。」[p]
「早めに会場へ向かおう。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「一限までまだ間に合う。」[p]
「急げば遅刻しない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「いつもの電車まであと三十分。」[p]
「今日も満員電車かな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ビルドが終わる頃かな。」[p]
「その間にコーヒーでも淹れよう。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「次のアポイントまで余裕がある。」[p]
「もう一件回れそうだ。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ランチタイムが始まる。」[p]
「ここから一気に忙しくなる。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「培養の時間だ。」[p]
「予定通り次の工程に進めよう。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.clock_check++;
game.status = "restaurant_staff";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*calendar

[tb_show_message_window  ]
[tb_start_tyrano_code]
[if exp="game.status == 'normal' "]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[if exp="game.calendar_check == 0"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「シンプルなカレンダーだ。」[p]
「予定は書き込まれていない。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「今月の日付だけが並んでいる。」[p]
「この日、何か約束があった気がする。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_start_tyrano_code]
[elsif exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「ライブまであと一週間だ。」[p]
「そろそろ追い込みだな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「来週から試験期間だった。」[p]
「計画通り進めないとな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「月末までに終わらせる案件が残ってる。」[p]
「今週も忙しいな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「今週中にリリース予定だった。」[p]
「レビューも終わらせないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「午後は取引先への訪問だった。」[p]
「移動時間も計算に入れないとな。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「シフト提出の締切、今日だった。」[p]
「忘れなくてよかった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
「来週から測定が始まる。」[p]
「試薬の発注、今日までだった。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[iscript]
game.all_check++;
game.calendar_check++;
game.status = "researcher";
[endscript]

[tb_hide_message_window  ]
[jump  storage="scene1.ks"  target="*common"  ]
*redefinition

[stopbgm  time="500"  ]
[bg  time="1000"  method="crossfade"  storage="181_20260710140546.png"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
# Observer
記録照合を開始します。[p]
[_tb_end_text]

[wait  time="1500"  ]
[tb_start_text mode=1 ]
# Observer
観測対象の記憶データに複数の矛盾を確認。[p]
同一個体に対し、複数の経歴が記録されています。[p]
[_tb_end_text]

[wait  time="800"  ]
[tb_start_text mode=1 ]
# Observer
最終判定を行ってください。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[tb_ptext_show  x="493"  y="332"  size="30"  color="0xffffff"  time="1000"  text="あなたは&nbsp;何者ですか。"  anim="false"  face="undefined"  edge="0x000000"  shadow="undefined"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="音楽家"  x="429"  y="159"  width="100"  height="20"  _clickable_img=""  target="*ed_musician"  autopos="false"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="学生"  x="672"  y="159"  width="100"  height="20"  _clickable_img=""  target="*ed_student"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="会社員"  x="431"  y="247"  width="100"  height="20"  _clickable_img=""  target="*ed_worker"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="プログラマ"  x="678"  y="247"  width="100"  height="20"  _clickable_img=""  target="*ed_programmer"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="営業"  x="426"  y="426"  width="100"  height="20"  _clickable_img=""  target="*ed_salesman"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="飲食店員"  x="673"  y="426"  width="100"  height="20"  _clickable_img=""  target="*ed_restaurant_staff"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="研究員"  x="428"  y="516"  width="100"  height="20"  _clickable_img=""  target="*ed_researcher"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="該当なし"  x="674"  y="513"  width="100"  height="20"  _clickable_img=""  target="*true_end"  ]
[s  ]
*ed_musician

[iscript]
game.status = "musician";
[endscript]

[jump  storage="scene1.ks"  target="*normal_end"  ]
*ed_student

[iscript]
game.status = "student";
[endscript]

[jump  storage="scene1.ks"  target="*normal_end"  ]
*ed_worker

[iscript]
game.status = "worker";
[endscript]

[jump  storage="scene1.ks"  target="*normal_end"  ]
*ed_programmer

[iscript]
game.status = "programmer";
[endscript]

[jump  storage="scene1.ks"  target="*normal_end"  ]
*ed_salesman

[iscript]
game.status = "salesman";
[endscript]

[jump  storage="scene1.ks"  target="*normal_end"  ]
*ed_restaurant_staff

[iscript]
game.status = "restaurant_staff";
[endscript]

[jump  storage="scene1.ks"  target="*normal_end"  ]
*ed_researcher

[iscript]
game.status = "researcher";
[endscript]

[jump  storage="scene1.ks"  target="*normal_end"  ]
*normal_end

[tb_ptext_hide  time="1000"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
# Observer
主人格を確定しました。[p]
記録を統合しています......[p]
[_tb_end_text]

[tb_start_text mode=1 ]
■□□□□□□□□□ 10%...[p]
■■■■■■■□□□ 70%...[p]
■■■■■■■■■■ 100%[p]
完了。[p]
矛盾する記録を削除しました。[p]
[_tb_end_text]

[tb_start_tyrano_code]
[if exp="game.status == 'musician' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
#
「そうだ……自分はギタリストだった。」[p]
「次のライブが近い。」[p]
「……」[p]
「こんなことしている場合じゃない。」[p]
「練習しないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'student' "]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
#
「そうだ……自分は学生だった。」[p]
「試験まで時間がない。」[p]
「……」[p]
「こんなことしている場合じゃない。」[p]
「勉強しないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'worker'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
#
「そうだ……自分は会社員だった。」[p]
「仕事が残っている。」[p]
「……」[p]
「こんなことしている場合じゃない。」[p]
「会社へ行かないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'programmer'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
#
「そうだ……自分はプログラマーだった。」[p]
「途中の開発が残っている。」[p]
「……」[p]
「こんなことしている場合じゃない。」[p]
「続きを作らないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'salesman'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
#
「そうだ……自分は営業だった。」[p]
「午後から商談がある。」[p]
「……」[p]
「こんなことしている場合じゃない。」[p]
「先方へ向かわないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'restaurant_staff'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
#
「そうだ……自分は飲食店で働いていた。」[p]
「開店まで時間がない。」[p]
「……」[p]
「こんなことしている場合じゃない。」[p]
「店へ向かわないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[elsif exp="game.status == 'researcher'"]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
#
「そうだ……自分は研究員だった。」[p]
「進めている実験がある。」[p]
「……」[p]
「こんなことしている場合じゃない。」[p]
「研究室へ戻らないと。」[p]
[_tb_end_text]

[tb_start_tyrano_code]
[else]
[_tb_end_tyrano_code]

[tb_start_text mode=1 ]
# Observer
予期せぬエラーが発生しました。[p]
実験を終了します。[p]
[_tb_end_text]

[tb_start_tyrano_code]
[endif]
[_tb_end_tyrano_code]

[tb_hide_message_window  ]
[bg  time="1000"  method="crossfade"  storage="181_20260710140553.png"  ]
[glink  color="black"  storage="title_screen.ks"  size="20"  text="タイトルへ戻る"  x="522"  y="513"  width=""  height=""  _clickable_img=""  target="*title"  ]
[s  ]
*true_end

[tb_ptext_hide  time="1000"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
# Observer
主人格候補なし。[p]
記録を統合できません。[p]
[_tb_end_text]

[tb_start_text mode=1 ]
#
「……違う。」[p]
「どれも、自分じゃない。」[p]
「……」[p]
「そうだ。」[p]
「俺は何者かを思い出したんじゃない。」[p]
「何者かにされそうになっていたんだ。」[p]
「こんなことしている場合じゃない。」[p]
「ここから出ないと。」[p]
[_tb_end_text]

[tb_start_text mode=1 ]
# Observer
……実験結果に異常を確認。[p]
実験を終了します。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[bg  time="1000"  method="crossfade"  storage="181_20260710140557.png"  ]
[glink  color="black"  storage="title_screen.ks"  size="20"  text="タイトルへ戻る"  x="522"  y="513"  width=""  height=""  _clickable_img=""  target="*title"  ]
[s  ]
