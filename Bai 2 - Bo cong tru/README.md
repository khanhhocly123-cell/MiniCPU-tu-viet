# Mini CPU tự viết

Mục tiêu, tự viết một con CPU 9 bit từ số không :3 .

**Bài 2: Bộ cộng trừ**

Trong bài này mình đi thiết kế một thanh ghi 9 bit, tiếp theo ta sẽ thiết kế một thành phần làm chức năng chính của thằng CPU chính là bộ cộng trừ
hồi trước mình học cnay qua con IC74LS283 gì á, nói chung đưa 4 bit A và B vào, sử dụng C xor với B ta sẽ được bộ +-. Thì 2 chức năng đầu tiên của con CPU
sẽ là cộng và trừ và mình mở rộng lên 9bit

Để làm bộ cộng trừ thì mình đã sử dụng 9 con FA và pphap loop bằng genvar i mình học từ B1

Nếu mà nói thì bài này khá chill :)) Cái khúc bựa chỉ là khúc viết Testbench vì ta cần phải viết #1 sau mỗi câu lệnh tính :))

Mình hiểu như này

( Mã khai báo nối dây logic)

Test case 1 <- Đang tính brmm brmm ( tốn 1s)
ĐK (Test 1) KQ 1  <- in ra màn hình ( tốn 0.5s )

Và bùm nó in ra KQ trước khi máy kịp tính :))) vì vậy phải sống chậm lại

Test case 1 <- Đang tính brmm brmm ( tốn 1s)
#1 -> sống chậm lại 1s
ĐK (Test 1) KQ 1  <- in ra màn hình ( tốn 0.5s ) -> KQ ĐÚNG!!

Mình đoán cnay xảy ra vì PMem nó tính toán song song ye nên là :))

bài này khá chiu k có gì nói cả và cũng chả có hình gì, bài sau nhé!

_Upd: À code t push bản cũ có một cái lỗi hoa-thường gì đó ở addsub thì phải :)) nên chạy testbench hơi ngố, mình quên _
