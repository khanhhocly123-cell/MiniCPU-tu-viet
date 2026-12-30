# Mini CPU tự viết

Mục tiêu, tự viết một con CPU 9 bit từ số không :3 .

**Bài 1: Thanh ghi và Flip flop**

Trong bài này mình đi thiết kế một thanh ghi 9 bit, bắt đầu với định nghĩa về thanh ghi, theo mình hình thanh ghi tức là một cái thanh :)) vì nó có độ dài á
kiểu dài 9bit 10 bit 1 tỷ bit và có tác dụng để ghi chép khi có vài điều kiện nhất định, ở Đây là Rin = 1 thì thanh sẽ ghi tương ứng với cạnh kích hoạt
của con Flip flop

Thanh ghi tạo từ MUX và D-FF, nếu bạn hỏi tại sao khong gắn luôn cổng and với Enable thì là để clock luôn chạy với Flipflop, còn tại sao lại cần như Clock luôn chạy thì mình đoán
là nó sẽ cần để đồng bố tín hiệu cho sau này ta thiết kế mở rộng lên

Dưới này là thanh ghi 3 bit mình tự vẽ



![Hình thanh ghi 3 bit](Bai 1 - Thanh ghi va Flip flop/964a3cf8-904f-4a42-b7f3-17b363e49dfe.png)


Từ đây mình viết code SV cho thanh ghi (reg.n) :)) Mình viết theo kiểu suy từ mạch ra nên sẽ hơi dài , tối ưu thì mình nghỉ chỉ cần xài always_ff xong xét thêm Rin nữa thì chúng
ta sẽ có mạch hoạt động tương tự :))

Code register thì mình học được cái intvar tạo biến i để chạy vòng lặp giống c khá hay và khởi tạo bằng generate và endgenerate
Giờ minh mới hiểu ý nghĩa mấy cái dut với ut, thực ra nó k phải danh hiệu cứng mà chỉ là cái tên (dut = device under test)
À qua vụ này mình cũng học được sự khác nhau giữa <= và = nữa, khá hay á

Sau đó là phần lạ nhất, viết testbench do mình trước toàn để AI viết, cảm giác tự viết Testbench khá mới lạ với mình

:)) Testbench là cái bàn kiểm thử, xài logic chứ k phải input logic vì uhh nó đã là cái mà ta đưa vô rồi, đây là nơi để ta kiểm thử mạch (testbenchregn.sv) , ở đây mình từng sai
khúc !== (VERY IMPORTENT!!!) vì Q ban đầu = x nên Q != 0 sẽ ra true :)) ye khá nhảm

Anyways thats all for today, à có cái ff cũng khá đáng coi nma thế là đc r.



