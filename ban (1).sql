-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th3 30, 2024 lúc 04:03 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `ban`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brand`
--

CREATE TABLE `brand` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `brand`
--

INSERT INTO `brand` (`id`, `name`, `created_at`) VALUES
(1, 'Nike', '2024-03-29 08:46:06'),
(2, 'Adidas', '2024-03-29 08:46:11'),
(3, 'Puma', '2024-03-29 08:46:18'),
(4, 'Vans', '2024-03-29 08:46:24'),
(5, 'Converse', '2024-03-29 08:46:30'),
(6, 'Giày mới', '2024-03-29 08:46:36');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `carts`
--

CREATE TABLE `carts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `prod_id` int(11) NOT NULL,
  `prod_qty` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `prod_id`, `prod_qty`, `created_at`) VALUES
(67, 4, 38, 2, '2024-03-30 10:42:49'),
(68, 4, 40, 1, '2024-03-30 10:42:56');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `category`
--

INSERT INTO `category` (`id`, `name`, `created_at`, `image`) VALUES
(1, 'Giày thể thao', '2023-11-09 07:40:38', '1703482547.jpeg'),
(2, 'Giày công sở', '2023-11-09 07:40:52', '1703482572.jpg'),
(3, 'Giày boot', '2023-11-09 07:41:08', '1703482608.jpg'),
(4, 'Giày trẻ em', '2023-11-09 07:41:25', '1703482640.jpg'),
(5, 'Giày thời trang:', '2023-11-09 07:41:36', '1703482667.jpg');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `helpper`
--

CREATE TABLE `helpper` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) NOT NULL,
  `message` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `helpper`
--

INSERT INTO `helpper` (`id`, `name`, `email`, `phone`, `message`, `status`, `created_at`) VALUES
(1, 'nq Thuong', 'thuong12dtnt@gmail.com', '0129434832', 'Qqqqq', 0, '2024-03-30 12:52:29');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `tracking_no` varchar(191) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) NOT NULL,
  `address` varchar(191) NOT NULL,
  `total_price` int(191) NOT NULL,
  `payment_mode` varchar(191) NOT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `shipping` varchar(255) NOT NULL,
  `status` tinyint(11) NOT NULL,
  `comments` varchar(191) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `prod_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `price` int(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `prod_id`, `qty`, `price`, `created_at`) VALUES
(30, 24, 39, 1, 12333, '2023-10-23 07:03:21'),
(31, 25, 38, 4, 2, '2023-10-23 07:22:29'),
(32, 26, 39, 20, 12333, '2023-10-24 00:38:12'),
(33, 27, 37, 1, 123, '2023-10-24 00:40:19'),
(34, 27, 38, 3, 2, '2023-10-24 00:40:19'),
(35, 28, 39, 1, 12333, '2023-10-24 01:13:41'),
(36, 29, 39, 1, 12333, '2023-10-24 01:14:05'),
(37, 30, 39, 20, 12333, '2023-10-27 23:10:09'),
(38, 31, 35, 1, 120000, '2023-11-12 21:00:05');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `productName` varchar(255) NOT NULL,
  `catid` int(11) NOT NULL,
  `brandid` int(11) NOT NULL,
  `product_desc` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `trending` tinyint(1) NOT NULL,
  `price` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product`
--

INSERT INTO `product` (`id`, `productName`, `catid`, `brandid`, `product_desc`, `image`, `quantity`, `trending`, `price`) VALUES
(37, 'Giày thể thao nam Jogarbola JG-VN32', 1, 6, 'Giày chạy bộ Jogarbola JG-VN32 không chỉ là mẫu giày chạy lý tưởng trên mọi cung đường, mà còn là item thời trang năng động có thể kết hợp với mỗi set đồ, dù là thể thao, hiphop hay casual.', '1711790384.jpg', 100, 1, '500000'),
(38, 'Giày Thể Thao MLB Chunky Liner Basic Cle 3ASXCLB3N-45RDS, 230', 1, 6, 'Đẹp', '1711790700.jpg', 50, 1, '2990000'),
(40, 'Giày thể thao nam Puma Osu NM màu Black/Dark Shadow/Red', 1, 3, 'Cảm giác thoải mái khi hoạt động thể thao', '1711790904.jpg', 80, 1, '2800000'),
(41, 'Giày thể thao Nike Jordan', 1, 1, 'Sản phẩm mới được giới trẻ ưa chuộng', '1711791057.jpg', 99, 1, '990000'),
(42, 'Giày lười nam công sở trẻ trung M201', 2, 6, 'Mũi giày thiết kế nhọn, ôm chân phù hợp với mọi lứa tuổi.', '1711791177.jpg', 90, 0, '900000'),
(43, 'Giày nam công sở trẻ trung M209', 2, 4, 'Mẫu giày lười nam đẹp M209 ra đời đáp ứng yêu cầu của các chàng trai hiện đại về một mẫu giày trẻ trung, năng động, thẩm mỹ và thiết kế ấn tượng. Với điểm nổi bật ở thiết kế ấn tượng, biến tấu phần dây xoắn phía trên một cách tinh tế, lịch lãm.', '1711791286.jpg', 100, 0, '1000000'),
(44, 'GIÀY DA NAM CÔNG SỞ, BUỘC DÂY BB', 2, 6, 'Sang trọng', '1711791436.jpg', 100, 0, '800000'),
(45, 'Giày công sở da bò BN009', 2, 6, 'Chất liệu da bò 100%', '1711791513.jpg', 50, 0, '1200000'),
(46, 'CX06-GIÀY DA CÔNG SỞ', 2, 3, 'Mẫu giày lười kiểu dáng công sở làm từ chất liệu da bò cao cấp có độ bền đẹp tự nhiên.', '1711791605.jpg', 60, 0, '1450000'),
(47, 'GIÀY THỂ THAO NAM GEMI – GIÀY SNEAKER MÀU ĐEN – XÁM, ĐẾ ÊM, FORM DÁNG HÀN QUỐC – G5296', 1, 2, 'Với thiết kế đa phong cách và tiện dụng', '1711792446.jpg', 200, 0, '560000'),
(48, 'Boot nữ cổ lửng da lộn phong cách Âu Mỹ sành điệu GBN165', 3, 3, 'Thiết kế với cổ cao lạ mắt, mũi nhọn và gót vuông xéo THỜI THƯỢNG là sự lựa chọn của nhiều ngôi sao hàng đầu.', '1711792570.jpg', 100, 1, '400000'),
(49, 'Giày Boots Nữ BU1182', 3, 5, 'Sản phẩm mới', '1711792665.jpg', 200, 1, '360000'),
(50, 'Giày boot nữ cổ cao', 3, 6, 'Hàng mới', '1711792751.jpg', 150, 0, '560000'),
(51, 'GIÀY BOOT NỮ THỜI TRANG MARTIN MÀU KEM', 3, 4, 'Thiết kế năng động, trẻ trung lại cực kỳ sành điệu, đây chính là một item tuyệt vời mà bạn sẽ không thể bỏ lỡ.', '1711792881.jpg', 200, 0, '280000'),
(52, 'Giày Boots Nữ Mũi Tròn CHRISTINA-Q BOT118D', 3, 6, 'Mẫu giày boot CHRISTINA-Q BOT118 thiết kế phù hợp với nhiều bản phối, đôi bốt thanh lịch, thông minh này có thể được kết hợp dễ dàng với quần jean và váy. Chế tác từ da bò cao cấp, chống thấm nước, xử lý theo công nghệ hiện đại ưu việt, thân thiện với môi', '1711793019.jpg', 100, 0, '1099000'),
(53, 'Giày trẻ em 18010', 4, 4, 'Giày cho trẻ em', '1711793248.jpg', 100, 1, '250000'),
(55, 'GIÀY THỂ THAO BÉ TRAI BÉ GÁI ÊM NHẸ KHÁNG KHUẨN PHONG CÁCH HÀN QUỐC', 4, 6, 'Giày thể thao bé trai bé gái êm nhẹ kháng khuẩn phong cách Hàn Quốc', '1711793451.jpg', 60, 0, '410000'),
(56, 'Giày Trẻ Em Adidas Chính Hãng', 4, 2, 'Giày thể thao thoải mái', '1711793518.jpg', 98, 0, '620000'),
(57, 'Giày Trẻ Em Skechers 98302L-NVBK', 4, 5, 'Giày skeckers', '1711793591.jpg', 120, 0, '545000'),
(58, 'Giày buộc dây thời trang phong cách thể thao', 5, 6, 'Phong cách trẻ trung năng động', '1711793702.jpg', 100, 1, '800000'),
(59, 'Giày thể thao nữ độn đế 5cm', 5, 3, 'Độn đế giúp tăng 5cm chiều cao', '1711793792.jpg', 80, 1, '900000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sales_report`
--

CREATE TABLE `sales_report` (
  `id` int(11) NOT NULL,
  `productName` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_sales` int(11) NOT NULL,
  `price` int(20) NOT NULL,
  `time_sales` int(2) NOT NULL,
  `prod_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `sales_report`
--

INSERT INTO `sales_report` (`id`, `productName`, `quantity`, `total_sales`, `price`, `time_sales`, `prod_id`) VALUES
(3, 'Giày Thể Thao MLB Chunky Liner Basic Cle 3ASXCLB3N-45RDS, 230', 7, 0, 2990000, 10, 38),
(4, 'Giày Thể Thao MLB Chunky Liner Basic Cle 3ASXCLB3N-45RDS, 230', 50, 7, 2990000, 10, 38),
(5, 'Giày Thể Thao MLB Chunky Liner Basic Cle 3ASXCLB3N-45RDS, 230', 50, 7, 2990000, 10, 38);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `shipping_unit`
--

CREATE TABLE `shipping_unit` (
  `id` int(11) NOT NULL,
  `name_ship` varchar(255) NOT NULL,
  `price` int(20) NOT NULL,
  `status` int(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `shipping_unit`
--

INSERT INTO `shipping_unit` (`id`, `name_ship`, `price`, `status`) VALUES
(2, 'Giao hàng tiết kiệm', 56900, 0),
(4, 'Loship', 30000, 0),
(5, 'Bee', 25000, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` int(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `type` int(11) NOT NULL,
  `token` varchar(20) DEFAULT 'Có',
  `status` int(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id_user`, `name`, `email`, `phone`, `password`, `created_at`, `type`, `token`, `status`) VALUES
(1, 'Admin', 'admin@gmail.com', '0375222123', 751, '2023-11-09 23:53:02', 1, '9486cd46ae6cd4828b5d', 0),
(2, 'ngochuyen', 'kh1@gmail.com', '0939643264', 751, '2024-02-24 20:52:46', 0, NULL, 0),
(3, 'huyenne', 'ngochuyen@gmail.com', '0123456789', 751, '2024-02-24 21:00:53', 0, NULL, 0),
(4, 'Nông Quốc Thương', 'thuong12dtnt@gmail.com', '0123456789', 0, '2024-03-12 00:21:41', 2, '2adf2ab2d105c6500e57', 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `prod_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `wishlist`
--

INSERT INTO `wishlist` (`id`, `prod_id`, `user_id`, `create_at`) VALUES
(1, 2, 12, '2024-11-14 03:01:21'),
(2, 6, 4, '2024-03-30 03:21:21'),
(3, 21, 4, '2024-03-30 05:43:09'),
(0, 37, 4, '2024-03-30 12:49:52');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `brand`
--
ALTER TABLE `brand`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk1` (`prod_id`),
  ADD KEY `fk2` (`user_id`);

--
-- Chỉ mục cho bảng `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `helpper`
--
ALTER TABLE `helpper`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk10` (`name`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk3` (`user_id`),
  ADD KEY `fk11` (`shipping`),
  ADD KEY `fk12` (`payment_id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk4` (`order_id`),
  ADD KEY `fk5` (`prod_id`);

--
-- Chỉ mục cho bảng `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk6` (`brandid`),
  ADD KEY `fk7` (`catid`);

--
-- Chỉ mục cho bảng `sales_report`
--
ALTER TABLE `sales_report`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `shipping_unit`
--
ALTER TABLE `shipping_unit`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `brand`
--
ALTER TABLE `brand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `carts`
--
ALTER TABLE `carts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT cho bảng `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `helpper`
--
ALTER TABLE `helpper`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT cho bảng `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT cho bảng `sales_report`
--
ALTER TABLE `sales_report`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `shipping_unit`
--
ALTER TABLE `shipping_unit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `fk1` FOREIGN KEY (`prod_id`) REFERENCES `product` (`id`),
  ADD CONSTRAINT `fk2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id_user`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
