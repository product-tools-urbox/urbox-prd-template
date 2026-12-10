# Kho PRD

Kho này giữ PRD của một dự án; PO là chủ kho. Product Design đọc PRD ở đây. Mỗi lần PO đẩy một bản mới, GitHub tự tạo một Release và gửi email cho người đang theo dõi kho, nên không ai phải hỏi "bản mới nhất là bản nào".

Kho bàn giao thiết kế cho Engineer là kho riêng của Product Design. Không đưa PRD vào kho đó.

## Đẩy một bản PRD mới: 3 bước, khoảng một phút

1. **Đặt tên file có số version ở cuối**: `PRD-ten-tinh-nang-v1.27.md`. Quy tắc: `<tên>-v<số version>.<đuôi file>`. Ưu tiên file Markdown `.md` vì so được từng dòng giữa hai bản; các dạng khác xem mục "Định dạng file" bên dưới.
2. **Đưa file vào thư mục của tính năng**. Trên github.com: mở thư mục (ví dụ `ten-tinh-nang/`) › **Add file** › **Upload files** › kéo file vào. Tính năng chưa có thư mục: ở trang đầu của kho bấm **Add file** › **Upload files** rồi kéo **cả thư mục** đã đặt đúng tên (ví dụ thư mục `ten-tinh-nang` chứa file PRD), không kéo riêng file. File nằm ngoài thư mục tính năng thì không được phát hành. Ở khung **Commit changes**: dòng tiêu đề ghi `PRD Tên tính năng v1.27`; ô mô tả ghi một đến ba dòng điểm đổi so với bản trước (mã quyết định mới, mục đã sửa). Bấm **Commit changes**. Dùng GitHub Desktop cũng được: chép file vào thư mục, Commit, bấm Push origin.
3. **Lấy dòng "PRD áp dụng"**. Đợi khoảng một phút, mở tab **Releases**: có Release mới tên `PRD ten-tinh-nang v1.27`. Trong Release có sẵn một dòng `PRD áp dụng: ten-tinh-nang v1.27 · <link>`. Chép dòng đó, dán vào đầu tài liệu Feedback của PO hoặc Câu hỏi gửi PO đang trao đổi với Product Design.

Xong ba bước là Product Design nhận email của GitHub và biết có bản mới. Nhắn thêm một câu trên chat nếu việc gấp.

## Viết PRD bằng Claude? Nhờ Claude chuẩn bị file (thay bước 1)

Gửi Claude câu dưới đây. Claude đặt tên file đúng quy ước, chuyển PRD sang `.md` và soạn sẵn tiêu đề, mô tả điểm đổi cho bước 2. Bạn vẫn là người đưa file lên GitHub: Claude không có quyền vào kho PRD.

- **Chat Claude thường:** Claude trả file `.md` để tải về. Làm bước 2 trên github.com, dán tiêu đề và mô tả Claude đã soạn vào khung Commit changes.
- **Claude Cowork đã nối thư mục kho PRD trên máy:** lần đầu, clone kho bằng GitHub Desktop (**File** › **Clone repository**) rồi nối thư mục đó vào Cowork. Claude ghi file thẳng vào thư mục tính năng. Mở GitHub Desktop, dán tiêu đề và mô tả, bấm **Commit** rồi **Push origin**.

```
Chuẩn bị PRD [tên tính năng] bản v[số version] để tôi đẩy lên kho PRD trên GitHub. PRD: [đính kèm file, hoặc bản vừa viết trong chat này]. Bản trước: [đính kèm, hoặc không có].
1. Lưu thành file Markdown tên PRD-[thư mục tính năng]-v[số version].md; chỉ đổi định dạng, giữ nguyên chữ, tiêu đề và bảng, không thêm bớt ý.
2. So với bản trước, soạn tiêu đề commit "PRD [tên tính năng] v[số version]" và một đến ba dòng mô tả điểm đổi (mã quyết định mới, mục đã sửa); không có bản trước thì ghi "Bản đầu".
3. Không đưa dữ liệu cá nhân thật của khách hàng, mật khẩu, khoá API vào file; thấy có thì báo tôi.
4. Chat đã nối thư mục kho PRD trên máy thì ghi file vào thư mục [thư mục tính năng]/, không sửa, không xoá file khác, không commit, không push; chưa nối thì trả file để tôi tải về.
```

Sau đó làm tiếp bước 3: lấy dòng "PRD áp dụng" trong tab Releases. Đọc lại file trước khi đẩy: Claude chỉ đổi định dạng; nội dung PRD là của bạn, sai một chữ là Product Design dựng theo chữ sai.

## Quy ước của kho

| Việc | Quy ước |
|---|---|
| Thư mục | Mỗi tính năng một thư mục, tên chữ thường không dấu, nối bằng gạch ngang: `ten-tinh-nang`, `tinh-nang-thu-hai` |
| Tên file | Kết thúc bằng `-v<số version>` trước đuôi file: `PRD-ten-tinh-nang-v1.27.md`. Số version là số PO đang dùng cho PRD |
| Sửa nội dung | Sửa gì cũng tăng số version: `v1.27` thành `v1.27.1` hoặc `v1.28`. Đẩy lại file cùng số version mà nội dung khác thì GitHub báo lỗi ở tab Actions và không phát hành |
| Bản cũ | Để nguyên trong thư mục hoặc xoá đều được; bản đã phát hành luôn còn trong tab Releases |
| Tính năng mới | **Add file** › **Create new file**, gõ tên `ten-tinh-nang/PRD-ten-tinh-nang-v1.0.md`, gõ đủ phần `ten-tinh-nang/` ở đầu (tới dấu `/` thì ô tên tách thành ô thư mục): GitHub tự tạo thư mục. Hoặc **Add file** › **Upload files**, kéo cả thư mục |
| Nhiều file cho một bản | Các file cùng số version trong một thư mục (ví dụ `.md` kèm `.pdf`) vào chung một Release |
| Dữ liệu | Không đưa dữ liệu cá nhân thật của khách hàng, mật khẩu, khoá API vào PRD |

## Định dạng file

Xếp theo độ chính xác khi Product Design so bản cũ với bản mới.

| Định dạng | Dùng khi | So hai bản |
|---|---|---|
| `.md` (khuyến nghị) | PRD chính. Google Docs: Tệp › Tải xuống › Markdown. Notion: Export › Markdown & CSV | Từng dòng, xem ngay trên GitHub |
| `.docx` | PRD viết bằng Word hay Google Docs; Word cũ `.doc` thì lưu lại thành `.docx` | Theo chữ; giữ tiêu đề và bảng, mất comment và tracked changes |
| `.html` | Xuất từ Notion, Confluence | Như `.docx` |
| `.txt` | Ghi chú ngắn | Từng dòng, không có tiêu đề, bảng |
| `.pdf` có lớp chữ | Chỉ khi không có bản gốc dạng khác | Theo chữ trích ra, bảng dễ vỡ |
| `.csv`, `.xlsx` (phụ lục) | Bảng quy tắc, ma trận trạng thái, danh mục mã | `.csv` từng dòng, `.xlsx` từng sheet |
| `.png`, `.jpg`, `.svg` (phụ lục) | Sơ đồ luồng, wireframe | Không so được: điểm đổi trong hình ghi bằng chữ ở PRD chính hoặc ô mô tả |

Phụ lục đặt tên `<tên>-<phần>-v<số version>.<đuôi>`, ví dụ `PRD-ten-tinh-nang-bang-trang-thai-v1.27.csv`, cùng thư mục và cùng số version với PRD chính để vào chung một Release. Phụ lục không đổi thì giữ tên cũ.

Không nhận: PDF scan hay ảnh chụp trang (không bôi chọn được chữ), file đặt mật khẩu, `.zip`, hoặc chỉ gửi link Notion, Google Docs, Confluence (xuất ra file trước).

## Tài liệu trao đổi với Product Design

Tên tài liệu, viết ở ứng dụng nào cũng dùng một cách:

- PO góp ý sau khi xem một bản thiết kế: `Feedback của PO · YYYY.MM.DD.N`, ví dụ `Feedback của PO · 2026.12.04.1`.
- Product Design hỏi PO: `Câu hỏi gửi PO · YYYY.MM.DD.N`, do Product Design đặt tên.

`YYYY.MM.DD` là ngày tạo tài liệu. `.N` là thứ tự tài liệu cùng loại trong ngày, luôn ghi kể cả `.1`. Trong cùng ngày, ý bổ sung cho bản thiết kế đang xem thì viết tiếp vào tài liệu đang mở; chỉ tạo tài liệu `.2` khi tài liệu trước đã đóng (Product Design đã ghi số Release xử lý) hoặc khi góp ý cho một bản thiết kế khác.

Ba dòng đầu của mỗi tài liệu:

```
Bản thiết kế: Release v2026.12.02.2 · <link xem prototype>
PRD áp dụng: ten-tinh-nang v1.27 · <link Release của PRD trong kho này>
Phạm vi: <task, module, tính năng hoặc sprint>
```

Góp ý nhắc tới một bản PRD mà dòng "PRD áp dụng" chưa ghi link thì Product Design chưa áp phần đó và hỏi lại link.

## Khi có lỗi

- Tab **Actions** báo đỏ sau khi đẩy: mở lần chạy đó, dòng lỗi nói rõ lý do (thường là tên thư mục có dấu hoặc khoảng trắng, hay đẩy lại cùng số version với nội dung khác). Sửa rồi đẩy lại.
- Sau hai phút chưa thấy Release, kể cả khi tab Actions báo xanh: kiểm tên file đã có `-v<số version>` ở cuối chưa và file đã nằm trong thư mục tính năng chưa. Sửa ngay trên github.com: mở file, bấm biểu tượng bút chì (file lớn: nút **…** › **Edit**), ở ô tên file gõ lại đúng tên, kể cả `ten-tinh-nang/` ở đầu, rồi bấm **Commit changes**.
- Lỡ đẩy nhầm file: đẩy bản đúng với số version cao hơn; không cần xoá Release cũ, ghi một dòng ở ô mô tả là bản nào thay bản nào.

## Khi bạn nghỉ việc hoặc bàn giao dự án

Kho nằm trong tài khoản GitHub của bạn. Tài khoản GitHub là của cá nhân, kể cả khi đăng ký bằng email công ty: GitHub không chuyển tài khoản cho công ty, và tài khoản đã bật xác thực hai lớp thì giữ hộp thư công ty cũng không đăng nhập lại được. Trước ngày nghỉ hoặc ngày bàn giao, chuyển kho cho PO kế nhiệm hoặc tài khoản GitHub của công ty: **Settings** › **General** › **Danger Zone** › **Transfer ownership**, gõ tên tài khoản nhận. Người đang được mời vào kho giữ nguyên quyền; bạn còn quyền ghi trên kho đã chuyển cho tới khi chủ mới gỡ.
