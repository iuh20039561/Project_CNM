<?php
include('includes/header.php');
include('../middleware/adminMiddleware.php');

?>
<div class="container">
    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header bg-primary">
                    <h4 class="text-white">Tạo báo cáo bán hàng</h4>
                </div>
                <div class="card-body">
                    <form action="xulybc.php" method="post">
                        Chọn sản phẩm:
                        <select name="product_code" class="form-control" required="">
                            <?php
                            $product = getAll("product");
                            if (mysqli_num_rows($product) > 0) {
                                foreach ($product as $item) {
                                    ?>
                                    <option value="<?= $item['id'] ?>">
                                        <?= $item['productName'] ?> 
                                    </option>
                                    <?php
                                }
                            } else {
                                echo "<option value=''>Không có sản phẩm nào</option>";
                            }
                            ?>
                        </select>

                        Số lượng tồn kho <input type="number" name="inventory_quantity" class="form-control" required="" readonly>
                        Số lượng đã bán <input type="number" name="sold_quantity" class="form-control" readonly>
                        Giá bán <input type="number" name="price" class="form-control" readonly>
                        <input type="submit" class="btn btn-block btn-danger" value="Tạo báo cáo">
                        <a href="admin.php" class="btn btn-block btn-primary">Quay lại</a>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<?php
include('includes/footer.php');
?>
