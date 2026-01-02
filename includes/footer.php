<div class="py-5" style="background-color: #E5E5E5;">
    <div class="container">
        <div class="row">
            <div class="col-md-3 text-white">
                <h4 class="text-danger fw-bold">Địa chỉ</h4>
                <div class="underline mb-2"></div>
                <p class="text-dark"> 12 Nguyễn Văn Bảo - P4 - Gò Vấp - Tp.HCM</p>
                <a href="+84 90000000"><i class="fa fa-phone"></i> +84 90000000</a><br>
                <a href="noithatviet@hotro.com"><i class="fa fa-envelope"></i> thoitrangviet@hotro.com</a>
            </div>

            <div class="col-md-4">
                <form action="function/userhelp.php" method="POST">
                    <h4 class="text-danger fw-bold">Liên hệ hỗ trợ</h4>
                    <div class="underline mb-2"></div>
                    <div class="col-md-12">
                        <label for="" class="">Tên</label>
                        <input type="text" class="form-control" required placeholder="Nhập tên..." name="name">
                    </div>
                    <div class="col-md-12">
                        <label for="" class="">Email</label>
                        <input type="text" class="form-control" required placeholder="Nhập Email..." name="email">
                    </div>
                    <div class="col-md-12">
                        <label for="" class="">SĐT</label>
                        <input type="text" class="form-control" required placeholder="Nhập số điện thoại..."
                            name="phone">
                    </div>
                    <div class="col-md-12">
                        <label for="message">Nội dung</label>
                        <textarea class="form-control" required placeholder="Nhập nội dung..."
                            name="message"></textarea>
                    </div>
                    <div class="col-md-12">
                        <button type="submit" name="helper"
                            class="btn btn-outline-secondary w-100 fw-bold mt-2">Gửi</button>
                    </div>
                </form>
            </div>

            <div class="col-md-5">
                <iframe
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3918.8582379826526!2d106.68427047480561!3d10.822158889329412!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3174deb3ef536f31%3A0x8b7bb8b7c956157b!2zVHLGsOG7nW5nIMSQ4bqhaSBo4buNYyBDw7RuZyBuZ2hp4buHcCBUUC5IQ00!5e0!3m2!1svi!2s!4v1710656405901!5m2!1svi!2s"
                    class="w-100 " height="250" style="border:0; " allowfullscreen="" loading="lazy"
                    referrerpolicy="no-referrer-when-downgrade"></iframe>
            </div>

        </div>
    </div>
</div>

<!-- Optional JavaScript; choose one of the two! -->
<script src="assets/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/jquery-3.7.1.min.js"></script>
<script src="assets/js/custom.js"></script>
<script src="assets/js/owl.carousel.min.js"></script>
<script src="//cdn.jsdelivr.net/npm/alertifyjs@1.13.1/build/alertify.min.js"></script>


<script>

    <?php
    if (isset($_SESSION['message'])) {
        ?>
        alertify.set('notifier', 'position', 'top-right');
        alertify.success('<?= $_SESSION['message'] ?>');
        <?php
        unset($_SESSION['message']);
    } ?>
</script>


</body>

</html>