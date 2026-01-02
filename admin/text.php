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

<form method="post" id="report-form"action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>">
    Nhập ID sản phẩm: <input type="text" name="product_id">
    <input type="submit" name="submit" value="Tìm kiếm">
</form>
<!-- form báo cáo -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <div class="col-12">
        <h1 style="text-align:center">Báo cáo bán hàng</h1>
            <form id="report-form" style="margin-left:670px">
                <div class="mb-3">
                    <label for="product-name" class="form-label ">Tên sản phẩm:</label>
                    <input type="text" class="form-control w-50" id="product-name" name="product-name" value="<?php echo $row['productName']; ?>" disabled>
                </div>
                <div class="mb-3">
                    <label for="price" class="form-label">Giá:</label>
                    <input type="number" class="form-control w-50" id="price" name="price" value="<?php echo $row['price']; ?>" disabled>
                </div>
                <div class="mb-3">
                    <label for="quantity-sold" class="form-label">Số lượng đã bán:</label>
                    <input type="number" class="form-control w-50" id="quantity-sold" name="quantity-sold" value="<?php echo $row['total']; ?>"disabled>
                </div>
                <div class="mb-3">
                    <label for="quantity-in-stock" class="form-label">Số lượng tồn kho:</label>
                    <input type="number" class="form-control w-50" id="quantity-in-stock" name="quantity-in-stock" value="<?php echo $row['quantity']; ?>" disabled>
                </div>
                <button type="submit" class="btn btn-primary" name="report-btn">Báo cáo</button>
                <button type="submit" class="btn btn-primary" name="quaylai">Quay Lại</button>
            </form>

    </div>
</body>
</html>

<?php
// Hiển thị thông báo lỗi (nếu có)
if (!empty($error)) {
    echo "<p>$error</p>";
}

include('includes/footer.php');
?>
