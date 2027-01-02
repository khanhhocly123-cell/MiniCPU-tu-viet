# Mini CPU tự viết

Mục tiêu, tự viết một con CPU 9 bit từ số không :3 .

**Bài 4: Program Counter**


yay sau khi nghỉ tết dương chơi thì mình đã quay lại, nay mình lại xài Excalidraw để vẽ các hình minh họa, bài này đối với mình cũng khá là căng đấy :)) vì khó hình dung
nhưng việc vẽ lưu đồ đã làm bài này dễ hơn khá nhiều

Mô tả về bài: Như trong hình, các bạn tự đọc nhé

Một lỗi mà mình mắc trong bài này là ban đầu mình cứ gắn and vào chân D con FF với Reset và gây ra việc reset cx phải chờ xung clock :)) sau đó mình mới biết là DFF cx
có chân reset tích cực thấp. Một cái nữa là về thứ tự ưu tiên lệnh trong CPU sẽ ưu tiên Load > Incr :))



![Hình mô tả PC](pc-1.png)


![FSM và mạch của PC](pc-2.png)


À và mai mình sẽ update test bench cho bài này nha!
