<?php
include('includes/header.php');
include('../middleware/adminMiddleware.php');
include('../admin/config/dbcon.php');

// Biến để lưu thông báo lỗi (nếu có)
$error = "";

// Xử lý khi form được gửi đi
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Kiểm tra xem ID sản phẩm có được nhập vào không
    if (empty($_POST["product_id"])) {
        $error = "Vui lòng nhập ID sản phẩm";
    } else {
        // Lấy ID sản phẩm từ form
        $product_id = $_POST['product_id'];

        // Truy vấn để lấy thông tin của sản phẩm được chọn
        $sql = "SELECT order_items.prod_id,`productName`,`quantity`,product.price, sum(order_items.qty) as total, month(order_items.created_at) as Month FROM `product` join order_items on product.id=order_items.prod_id WHERE product.id = $product_id ";
        $result = $con->query($sql);

        // Kiểm tra xem có kết quả trả về hay không
        if ($result->num_rows > 0) {
            $row = $result->fetch_assoc();
            // Hiển thị thông tin của sản phẩm
            echo "ID sản phẩm: " .$row['prod_id']. "<br>";
            echo "Tổng đã bán: " . $row["total"] . "<br>";
            echo "Tên Sản Phẩm: " . $row["productName"] . "<br>";
            echo "Số Lượng: " . $row["quantity"] . "<br>";
            echo "Giá: " . $row["price"] . "<br>";
            echo "Tháng đã bán " . $row["Month"] . "<br>";  
            $_SESSION['report']=$row;
        } else {
            $error = "Không tìm thấy sản phẩm với ID này";
        }
        // Đóng kết nối
        $con->close();
    }
}
if(isset($_POST["report_btn"])) {
    // Kiểm tra xem có dữ liệu sản phẩm đã được tìm kiếm hay không
    if (!empty($_SESSION['report'])) {
        $row= $_SESSION['report'];
        $productName = $row["productName"];
        $quantity = $row["quantity"];
        $total_sales = $row["total"]; // Tính tổng doanh thu
        $price = $row["price"];
        $time_sales = $row["Month"]; // Thời gian bán hàng hiện tại
        $prod_id = $row["prod_id"];

        // Chuẩn bị câu lệnh SQL để thêm dữ liệu vào bảng sales_report
        $report_sql = "INSERT INTO `sales_report` (`productName`, `quantity`, `total_sales`, `price`, `time_sales`, `prod_id`) 
                      VALUES ('$productName', '$quantity', '$total_sales', '$price', '$time_sales', '$prod_id')";

        // Thực thi câu lệnh SQL
        if ($con->query($report_sql) === TRUE) {
            echo "Báo cáo đã được tạo thành công";
        } else {
            echo "Lỗi: " . $con->error;
        }
    } else {
        echo "Không có thông tin sản phẩm để tạo báo cáo";
    }
}
?>

<form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>">
    Nhập ID sản phẩm: <input type="text" name="product_id">
    <input type="submit" name="submit" value="Tìm kiếm">
    <tr>
        <td>
            <button type="submid" name="report_btn" class="btn btn-primary">Tạo báo cáo</button>
        </td>
    </tr>
</form>
<!-- form báo cáo -->
<form action="">
    <div>
        <tr>
            <td></td>
        </tr>
    </div>
</form>

<?php
// Hiển thị thông báo lỗi (nếu có)
if (!empty($error)) {
    echo "<p>$error</p>";
}





include('includes/footer.php');
?>
