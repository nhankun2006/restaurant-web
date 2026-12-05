-- ============================================
-- Ẩm Thực Cây Tùng — Full Seed Script (Data Only)
-- Contains: Categories, Events, and Full Menu Items (with image_url mapped to static/images/food/)
-- Run: psql -U postgres -d restaurant -f backend/seed_full_menu.sql
-- ============================================

-- Xóa dữ liệu cũ và reset ID trước khi nạp lại
TRUNCATE TABLE combo_menu_items, combo_menus, banquet_services, banquet_bookings, bookings, menu_items, gallery_images, galleries, categories RESTART IDENTITY CASCADE;

-- 1. Insert Categories
INSERT INTO categories (name, slug, description, image_url) VALUES
    ('Món gỏi', 'mon-goi', 'Các món gỏi thanh mát, chua cay khai vị đậm đà hương vị truyền thống.', '/images/categories/goi.jpg'),
    ('Món súp', 'mon-sup', 'Các món súp nóng hổi, bổ dưỡng và khai vị tinh tế.', '/images/categories/sup.jpg'),
    ('Món gà', 'mon-ga', 'Các món chế biến từ gà thả vườn tươi ngon, đậm vị.', '/images/categories/ga.jpg'),
    ('Món chim', 'mon-chim', 'Món ăn từ chim bồ câu bổ dưỡng, chế biến công phu.', '/images/categories/chim.jpg'),
    ('Món vịt', 'mon-vit', 'Các món vịt nướng, tiềm, nấu chao đậm đà.', '/images/categories/vit.jpg'),
    ('Món bò', 'mon-bo', 'Thịt bò tươi mềm chế biến phong phú từ né, hầm đến lúc lắc.', '/images/categories/bo.jpg'),
    ('Món cá', 'mon-ca', 'Cá tươi ngon hấp Hồng Kông, om riềng mẻ, chiên giòn sốt cam.', '/images/categories/ca.jpg'),
    ('Món mực', 'mon-muc', 'Mực tươi giòn sần sật hấp hành, xào sa tế, chiên giòn.', '/images/categories/muc.jpg'),
    ('Món heo', 'mon-heo', 'Heo rừng, sườn non, lưỡi heo chế biến nướng, xào lăn, giả cầy.', '/images/categories/heo.jpg'),
    ('Món lẩu', 'mon-lau', 'Lẩu Thái, lẩu hải sản, lẩu cá, lẩu dê nghi ngút khói.', '/images/categories/lau.jpg'),
    ('Món hải sâm', 'mon-hai-sam', 'Hải sâm cao cấp xào đông cô, bào ngư, gân nai.', '/images/categories/hai-sam.jpg'),
    ('Món cua', 'mon-cua', 'Cua lột chiên bơ, cua rang me, cua hấp gừng tươi ngon.', '/images/categories/cua.jpg'),
    ('Món chân giò', 'mon-chan-gio', 'Giò heo chiên giòn, hầm thuốc Bắc, um dưa cải.', '/images/categories/chan-gio.jpg'),
    ('Món dồi trường', 'mon-doi-truong', 'Dồi trường giòn sần sật hấp gừng, xào bông cải, nhúng mẻ.', '/images/categories/doi-truong.jpg'),
    ('Món dê, thỏ & nai', 'mon-de-tho-nai', 'Đặc sản dê, thỏ, nai hấp tía tô, xào lăn, tái riềng.', '/images/categories/de-tho-nai.jpg'),
    ('Món tôm', 'mon-tom', 'Tôm tươi ủ muối, nướng muối ớt, hấp bia, cháy tỏi.', '/images/categories/tom.jpg')
ON CONFLICT (slug) DO UPDATE SET 
    name = EXCLUDED.name,
    description = EXCLUDED.description,
    image_url = EXCLUDED.image_url;

-- 2. Insert Menu Items (mapped with static/images/food/ image files)

-- 1. Món gỏi
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi ngó sen tôm thịt', 'Ngó sen giòn ngọt kết hợp tôm sú và thịt ba chỉ tươi ngon.', 120000, '/images/food/khai_vi_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi sò huyết nấm tuyết', 'Sò huyết tươi béo ngậy trộn nấm tuyết giòn sần sật.', 140000, '/images/food/goi_so_huyet_nam_tuyet.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi củ hủ dừa tôm thịt', 'Củ hủ dừa Miền Tây ngọt mát trộn tôm thịt đậm đà.', 135000, '/images/food/khai_vi_2.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi xoài tôm thịt', 'Xoài keo bào sợi chua ngọt trộn tôm thịt thơm ngon.', 115000, '/images/food/goi_xoai_tom_thit.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi bưởi hương dừa', 'Tép bưởi mọng nước kết hợp cơm dừa bào sợi thơm lừng.', 130000, '/images/food/goi_buoi_huong_dua.png', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi lưỡi heo bao tử', 'Lưỡi heo và bao tử giòn ngon trộn nước mắm chua ngọt.', 125000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi mực', 'Mực tươi luộc tới giòn ngọt trộn rau răm hành tây.', 135000, '/images/food/goi_muc.png', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi rong biển', 'Rong biển thanh mát trộn hải sản và sốt chua cay.', 120000, '/images/food/goi_rong_bien.png', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi lưỡi heo thập cẩm', 'Lưỡi heo giòn kết hợp rau củ bào sợi rưới sốt đậm đà.', 130000, '/images/food/goi_luoi_heo_thap_cam.png', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi bò sốt me', 'Bò tái mềm mọng rưới sốt me chua ngọt cay dịu.', 140000, '/images/food/goi_bo_sot_me.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi ngó sen gà xé', 'Thịt gà ta xé phay trộn ngó sen tươi giòn.', 125000, '/images/food/goi_ngo_sen_ga_xe.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi tiến vua gà xé', 'Rau tiến vua giòn sần sật kết hợp gà xé phay bóp rau răm.', 135000, '/images/food/goi_tien_vua_ga_xe.png', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi mực chua cay kiểu Thái', 'Mực tươi trộn sốt Thái chua cay đậm vị.', 145000, '/images/food/goi_muc_chua_cay_kieu_thai.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi bò tôm kiểu Thái', 'Thịt bò tái ngọt kết hợp tôm tươi và sốt chanh sa tế Thái.', 150000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-goi'), 'Gỏi bồn bồn tôm thịt', 'Đặc sản bồn bồn Miền Tây giòn xốp trộn tôm thịt.', 130000, '/images/food/goi_bon_bon_tom_thit.png', false, true);

-- 2. Các món súp
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-sup'), 'Súp cua nấm gà', 'Thịt cua tươi kết hợp nấm hương và gà xé sánh mịn.', 45000, '/images/food/sup_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-sup'), 'Súp tôm cua', 'Súp đậm đà vị ngọt từ tôm và cua biển tươi.', 50000, '/images/food/sup_2.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-sup'), 'Súp gà nấm hương', 'Gà ta hầm nấm hương thơm lừng thanh vị.', 40000, '/images/food/sup_ga_nam_huong.png', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-sup'), 'Súp cua nấm linh chi', 'Cua tươi kết hợp nấm linh chi bổ dưỡng.', 55000, '/images/food/sup_cua_nam_linh_chi.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-sup'), 'Súp cua nấm tuyết', 'Thịt cua kết hợp nấm tuyết giòn thanh.', 48000, '/images/food/sup_cua_nam_tuyet.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-sup'), 'Súp lươn', 'Súp lươn Nghệ An đậm đà bổ dưỡng.', 55000, '/images/food/sup_luon.jpg', false, true);

-- 3. Các món gà
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà hấp lá chanh', 'Gà ta thả vườn hấp lá chanh thơm lừng da giòn.', 280000, '/images/food/ga_hap_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà hấp cải bẹ', 'Gà hấp cùng cải bẹ xanh vị đắng nhẹ thanh mát.', 280000, '/images/food/ga_hap_cai_be.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà bó xôi', 'Gà nguyên con bọc xôi chiên phồng da giòn rụm.', 350000, '/images/food/ga_bo_xoi.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà hấp nấm', 'Gà hấp các loại nấm quý ngọt vị.', 290000, '/images/food/ga_hap_nam.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà hấp hành', 'Gà ta hấp hành củ ngọt ngào béo ngậy.', 280000, '/images/food/ga_hap_hanh.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà rang me', 'Thịt gà giòn rụm sốt me chua ngọt.', 250000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà xào sa tế', 'Thịt gà xào sa tế cay nồng đưa cơm.', 220000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà xào sả ớt', 'Gà xào sả ớt thơm cay chuẩn vị Việt.', 220000, '/images/food/ga_xao_sa_ot.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà chiên nước mắm', 'Gà chiên giòn áo lớp nước mắm tỏi ớt đậm đà.', 240000, '/images/food/ga_chien_nuoc_mam.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà rang muối', 'Gà chiên giòn xóc muối hột và sả chiên.', 250000, '/images/food/ga_rang_muoi.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà nấu nho', 'Gà hầm nho tươi sốt béo ngậy ăn kèm bánh mì.', 290000, '/images/food/ga_nau_nho.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gỏi gà rau răm', 'Gà xé phay bóp rau răm chanh tỏi ớt.', 240000, '/images/food/goi_ga_rau_ram.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Cà ri gà bánh mì', 'Cà ri gà nước cốt dừa béo lỏng dùng kèm bánh mì nóng.', 260000, '/images/food/ca_ri_ga_banh_mi.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà la-gu bánh mì', 'Gà la-gu củ quả khoai tây ăn cùng bánh mì giòn.', 260000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ga'), 'Gà tiềm thuốc Bắc', 'Gà ác/gà ta tiềm thuốc Bắc bổ dưỡng hồi phục sức khỏe.', 320000, '/images/food/ga_tiem_thuoc_bac.jpg', true, true);

-- 4. Các món chim
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-chim'), 'Bồ câu tần hạt sen', 'Chim bồ câu hầm hạt sen táo đỏ bổ dưỡng.', 180000, '/images/food/chim_cau_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-chim'), 'Xôi hạt sen chim câu', 'Xôi dẻo thơm ăn kèm thịt chim câu xào đậm đà.', 220000, '/images/food/chim_cau_2.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-chim'), 'Cháo chim câu hạt sen', 'Cháo bồ câu sánh mịn hầm hạt sen thơm ngon.', 170000, '/images/food/chao_chim_cau_hat_sen.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-chim'), 'Chim câu quay bánh bao', 'Chim câu quay da giòn rụm dùng kèm bánh bao chiên.', 200000, NULL, false, true);

-- 5. Các món vịt
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-vit'), 'Vịt nướng Vân Đình', 'Vịt nướng than hoa thơm lừng gia vị chuẩn Vân Đình.', 280000, '/images/food/vit_nuong_van_dinh.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-vit'), 'Vịt nấu chao', 'Vịt nấu chao môn đậm đà béo ngậy Miền Tây.', 320000, '/images/food/vit_nau_chao.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-vit'), 'Vịt tiềm mì', 'Vịt tiềm nấm thảo mộc ăn cùng mì trứng.', 160000, '/images/food/vit_tiem_mi.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-vit'), 'Vịt tiềm bát trân', 'Vịt tiềm 8 vị thảo mộc thuốc Bắc bổ dưỡng.', 350000, '/images/food/vit_tiem_bat_tran.jpg', false, true);

-- 6. Các món bò
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò né', 'Bò né chảo nóng bơ tỏi áp chảo xèo xèo.', 150000, '/images/food/bo_ne.png', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò nấu rượu vang - Bánh mì', 'Bò hầm rượu vang đỏ Pháp sốt sánh mịn kèm bánh mì.', 220000, NULL, true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò hầm tiêu xanh - Bánh mì', 'Bò hầm tiêu xanh Phú Quốc cay nồng đưa vị.', 210000, NULL, true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò nấu la-gu - Bánh mì', 'Bò la-gu khoai tây cà rốt đậm đà.', 200000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò nấu cà ri - Bánh mì', 'Cà ri bò nước cốt dừa thơm béo.', 200000, '/images/food/bo_nau_ca_ri_banh_mi.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò lúc lắc khoai tây chiên', 'Bò xào lúc lắc mộng nước kèm khoai tây chiên giòn.', 180000, '/images/food/bo_luc_lac_khoai_tay_chien.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò Tây Ban Nha', 'Bò nướng gia vị Tây Ban Nha sốt cay béo.', 240000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò tơ tái mè', 'Bò tơ tái mềm trộn mè rang thơm phức.', 170000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-bo'), 'Bò bóp thấu', 'Bò bóp thấu khế chua chuối chát vị truyền thống.', 160000, '/images/food/bo_bop_thau.jpg', false, true);

-- 7. Các món cá
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá chép om dưa', 'Cá chép om dưa chua thì là đậm vị Bắc.', 260000, '/images/food/ca_chep_om_dua.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá om riềng mẻ', 'Cá tươi om riềng mẻ thơm nồng.', 250000, '/images/food/ca_om_rieng_me.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá chẽm lăn bột chiên giòn', 'Cá chẽm phi lê chiên giòn sốt chấm bơ tỏi.', 280000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá chẽm hấp Hồng Kông', 'Cá chẽm hấp nước tương Hồng Kông hành xé.', 320000, '/images/food/ca_chem_hap_hong_kong.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá chẽm hấp kiểu kỳ lân', 'Cá chẽm hấp nấm đông cô nấm mèo và thịt nướng.', 330000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá chẽm hấp tàu xì', 'Cá chẽm hấp sốt tàu xì đậm đà thơm phức.', 320000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá lóc hấp bầu', 'Cá lóc nguyên con hấp trái bầu ngọt mát.', 240000, '/images/food/ca_loc_hap_bau.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá trứng chiên giòn', 'Cá trứng Nauy chiên giòn rụm chấm mắm me.', 140000, '/images/food/ca_trung_chien_gion.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Phi lê cá sốt cam', 'Phi lê cá áp chảo sốt cam tươi thanh dịu.', 220000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Phi lê cá chiên sốt chua ngọt', 'Cá chiên xù sốt chua ngọt rau củ.', 200000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá chẽm sốt cam', 'Cá chẽm nguyên con rưới sốt cam ngọt mát.', 300000, '/images/food/ca_chem_sot_cam.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-ca'), 'Cá sấu xào sa tế', 'Thịt cá sấu săn chắc xào sa tế cay nồng.', 220000, NULL, false, true);

-- 8. Các món mực
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-muc'), 'Mực hấp hành', 'Mực ống giòn ngọt hấp hành gừng thơm lừng.', 190000, '/images/food/muc_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-muc'), 'Mực xào nấm hương', 'Mực xào nấm hương và rau củ tươi.', 180000, '/images/food/muc_xao_nam_huong.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-muc'), 'Mực xào thơm', 'Mực xào dứa chua ngọt giòn sần sật.', 180000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-muc'), 'Mực xào sa tế', 'Mực tươi xào sa tế ớt chuông cay đậm.', 190000, '/images/food/muc_2.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-muc'), 'Mực chiên giòn', 'Mực tẩm bột chiên giòn chấm sốt mayonnaise.', 185000, '/images/food/muc_chien_gion.jpg', false, true);

-- 9. Các món heo
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Heo quay & bánh bao chiên', 'Heo quay giòn da quét mật ong được chặt nhỏ ăn kèm với bánh bao chiên kiểu Trung Hoa.', 210000, '/images/food/heo_quay_&_banh_bao_chien.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Heo rừng hấp tía tô', 'Heo rừng thái mỏng hấp lá tía tô chấm mắm tôm/chao.', 210000, '/images/food/heo_rung_hap_tia_to.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Heo rừng xào lăn', 'Heo rừng xào lăn nước cốt dừa sả ớt.', 210000, '/images/food/heo_rung_xao_lan.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Heo rừng xào sa tế', 'Heo rừng xào sa tế cay thơm nồng.', 200000, '/images/food/heo_rung_xao_sa_te.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Heo rừng nấu giả cầy', 'Heo rừng nấu riềng sả mẻ chuẩn vị miền Bắc.', 220000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Sườn non sốt chua cay', 'Sườn non chiên sốt chua cay đậm đà.', 180000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Sườn non nấu lagu – Bánh mì', 'Sườn heo hầm lagu rau củ bánh mì giòn.', 190000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Sườn non nướng ngũ vị', 'Sườn nướng than hoa ướp sốt ngũ vị hương.', 200000, '/images/food/heo_chien.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-heo'), 'Lưỡi heo nấu đậu', 'Lưỡi heo giòn mềm hầm đậu white beans béo ngậy.', 180000, NULL, false, true);

-- 10. Các món lẩu
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu Thái chua cay', 'Lẩu Thái nước dùng chua cay đậm đà hải sản tôm mực.', 350000, '/images/food/lau_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu hải sản', 'Lẩu hải sản thập cẩm tôm, mực, cá, nghêu.', 380000, '/images/food/lau_hai_san.webp', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu cá bớp', 'Lẩu cá bớp lá giang chua ngọt thanh mát.', 360000, '/images/food/lau_ca_bop.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu cá lăng', 'Lẩu cá lăng măng chua thơm ngon đặc sắc.', 360000, '/images/food/lau_ca_lang.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu cá tầm', 'Lẩu cá tầm sụn giòn ngọt nước dùng măng chua.', 450000, '/images/food/lau_ca_tam.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu cua đồng', 'Lẩu cua đồng riêu béo ngậy kèm bắp bò và mồng tơi.', 320000, '/images/food/lau_cua_dong.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu ba ba', 'Lẩu ba ba chuối đậu thuốc Bắc bổ dưỡng.', 550000, NULL, true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu cá mú rau ngót', 'Lẩu cá mú tươi ngọt kết hợp rau ngót thanh nhiệt.', 420000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu cá thác lác', 'Lẩu chả cá thác lác khổ qua đậm đà thanh mát.', 320000, '/images/food/lau_ca_thac_lac.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu nấm hải sản', 'Lẩu nấm tổng hợp ngọt thanh kèm hải sản.', 380000, '/images/food/lau_nam_hai_san.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu cá chép nấu riêu', 'Lẩu cá chép riêu cua dưa chua đậm đà.', 320000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu dê', 'Lẩu thịt dê tươi hầm thuốc Bắc ăn kèm mì rau.', 390000, '/images/food/lau_de.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-lau'), 'Lẩu cá chép giòn', 'Lẩu cá chép giòn ngọt sần sật măng chua.', 380000, '/images/food/lau_ca_chep_gion.jpg', false, true);

-- 11. Các món hải sâm
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-hai-sam'), 'Hải sâm xào đông cô', 'Hải sâm xào nấm đông cô sốt dầu hàu đậm đà.', 350000, '/images/food/hai_sam_xao_dong_co.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-hai-sam'), 'Hải sâm gân nai xào đông cô', 'Hải sâm kết hợp gân nai dẻo quánh xào nấm.', 420000, NULL, true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-hai-sam'), 'Hải sâm bào ngư xào đông cô', 'Hải sâm và bào ngư tươi xào nấm đông cô thượng hạng.', 550000, '/images/food/hai_sam_bao_ngu_xao_dong_co.jpg', true, true);

-- 12. Các món cua
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-cua'), 'Cua lột chiên bơ', 'Cua lột chiên bơ tỏi giòn tan béo ngậy.', 280000, '/images/food/cua_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-cua'), 'Cua rang me', 'Cua biển tươi sốt me chua ngọt đậm vị.', 350000, '/images/food/cua_rang_me.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-cua'), 'Cua thịt rang muối Hương Cảng', 'Cua thịt xóc muối tỏi ớt giòn rụm.', 360000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-cua'), 'Cua hấp gừng', 'Cua hấp gừng sả giữ trọn vị ngọt tự nhiên.', 340000, '/images/food/cua_hap_gung.jpg', false, true);

-- 13. Các món chân giò
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-chan-gio'), 'Giò heo giả cầy', 'Giò heo nấu riềng mẻ sả ướp đậm đà chuẩn Bắc.', 220000, '/images/food/gio_heo_gia_cay.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-chan-gio'), 'Giò heo hầm thuốc Bắc', 'Giò heo hầm mềm với táo đỏ hạt sen bổ dưỡng.', 250000, '/images/food/chan_gio_2.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-chan-gio'), 'Giò heo um dưa cải', 'Giò heo um dưa chua đậm đà hao cơm.', 220000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-chan-gio'), 'Giò heo chiên giòn', 'Giò heo chiên da giòn rụm chấm nước mắm chua ngọt.', 260000, '/images/food/chan_gio_1.png', true, true);

-- 14. Các món dồi trường
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-doi-truong'), 'Dồi trường hấp gừng', 'Dồi trường tươi giòn hấp gừng hành thơm nức.', 190000, '/images/food/doi_truong_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-doi-truong'), 'Dồi trường xào bông cải', 'Dồi trường xào bông cải xanh tươi sần sật.', 180000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-doi-truong'), 'Dồi trường nhúng mẻ', 'Dồi trường nhúng nước dùng mẻ chua thanh.', 200000, '/images/food/doi_truong_2.png', true, true);

-- 15. Các món dê, thỏ và nai
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Dê hấp tía tô', 'Thịt dê tươi hấp lá tía tô thơm phức chấm chao.', 220000, '/images/food/de_hap_tia_to.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Dê xào lăn', 'Thịt dê xào lăn nước cốt dừa hành tây.', 220000, '/images/food/de_xao_lan.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Dê nhúng mẻ', 'Dê thái mỏng nhúng mẻ chua ngọt dịu.', 230000, '/images/food/de_nhung_me.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Dê tái chanh', 'Thịt dê tái chanh trộn sả vừng thơm giòn.', 210000, '/images/food/de_tai_chanh.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Dê tái riềng', 'Dê tái trộn riềng giã nồng vị béo.', 210000, '/images/food/de_tai_rieng.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Thỏ né bánh đa', 'Thịt thỏ né chảo nóng dùng kèm bánh đa giòn.', 210000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Thỏ tái riềng mè', 'Thịt thỏ tái riềng rắc mè rang thơm phức.', 200000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Thỏ xào lăn', 'Thịt thỏ xào lăn đậm đà gia vị.', 210000, '/images/food/tho_xao_lan.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Thỏ cà ri – Bánh mì', 'Thỏ nấu cà ri cốt dừa béo ngậy kèm bánh mì.', 220000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Thỏ chiên giòn', 'Thịt thỏ tẩm bột chiên giòn rụm.', 200000, '/images/food/tho_chien_gion.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Thỏ tẩm mè chiên giòn', 'Thịt thỏ tẩm mè chiên thơm béo.', 210000, NULL, false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Nai né bánh đa', 'Thịt nai né chảo bơ sả ăn cùng bánh đa.', 220000, NULL, true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-de-tho-nai'), 'Nai xào lăn', 'Thịt nai săn chắc xào lăn nước cốt dừa.', 220000, '/images/food/nai_xao_lan.jpg', false, true);

-- 16. Các món tôm
INSERT INTO menu_items (category_id, name, description, price, image_url, is_featured, is_available) VALUES
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm ủ muối', 'Tôm sú ủ muối hột giòn ngọt đậm đà.', 220000, '/images/food/tom_rang_1.png', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm rang muối', 'Tôm rang muối Hồng Kông giòn rụm.', 220000, '/images/food/tom_rang_muoi.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm hấp bia', 'Tôm tươi hấp bia sả thơm ngọt tự nhiên.', 210000, '/images/food/tom_hap_bia.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm hấp nước dừa', 'Tôm hấp nước dừa xiêm béo ngọt.', 220000, '/images/food/tom_hap_nuoc_dua.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm rang me', 'Tôm rang sốt me chua ngọt cay dịu.', 210000, '/images/food/tom_rang_me.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm cháy tỏi', 'Tôm chiên cháy tỏi phi thơm lừng.', 230000, '/images/food/tom_chay_toi.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm nướng muối ớt', 'Tôm nướng sa tế muối ớt đậm đà cay nồng.', 230000, '/images/food/tom_nuong_muoi_ot.jpg', true, true),
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm chiên giòn', 'Tôm tẩm bột xù chiên giòn chấm mayonnaise.', 200000, '/images/food/tom_chien_gion.jpg', false, true),
    ((SELECT id FROM categories WHERE slug = 'mon-tom'), 'Tôm tái Thái', 'Tôm sú tươi tái chanh sốt Thái chua cay bùng vị.', 240000, '/images/food/tom_tai_thai.jpg', true, true);

-- ============================================
-- 4. Insert Combo Menus & Combo Menu Items
-- ============================================

WITH inserted_menus AS (
    INSERT INTO combo_menus (name, slug, sort_order) VALUES
    ('Menu 1', 'menu-1', 1),
    ('Menu 2', 'menu-2', 2),
    ('Menu 3', 'menu-3', 3),
    ('Menu 4', 'menu-4', 4),
    ('Menu 5', 'menu-5', 5),
    ('Menu 6', 'menu-6', 6),
    ('Menu 7', 'menu-7', 7),
    ('Menu 8', 'menu-8', 8),
    ('Menu 9', 'menu-9', 9),
    ('Menu 10', 'menu-10', 10),
    ('Menu 11', 'menu-11', 11),
    ('Menu 12', 'menu-12', 12),
    ('Menu 13', 'menu-13', 13),
    ('Menu 14', 'menu-14', 14),
    ('Menu 15', 'menu-15', 15),
    ('Menu 16', 'menu-16', 16),
    ('Menu 17', 'menu-17', 17),
    ('Menu 18', 'menu-18', 18),
    ('Menu 19', 'menu-19', 19),
    ('Menu 20', 'menu-20', 20),
    ('Menu 21', 'menu-21', 21),
    ('Menu 22', 'menu-22', 22),
    ('Menu 23', 'menu-23', 23),
    ('Menu 24', 'menu-24', 24),
    ('Menu 25', 'menu-25', 25)
    RETURNING id, name
)
INSERT INTO combo_menu_items (combo_menu_id, item_name, sort_order)
SELECT id, item, row_number() OVER (PARTITION BY id) - 1
FROM (
    SELECT id, unnest(ARRAY[
        'Soup hải sản hột gà', 'Gỏi ngó sen tôm thịt', 'Nai né', 'Bò nấu tiêu xanh', 'Lẩu thái hải sản', 'Rau câu'
    ]) as item FROM inserted_menus WHERE name = 'Menu 1'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Soup hải sản trứng cút', 'Gỏi củ hủ dừa tôm thịt', 'Bò né', 'Mực hấp hành gừng', 'Lẩu hải sản tươi sống', 'Trái cây thập cẩm'
    ]) FROM inserted_menus WHERE name = 'Menu 2'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Soup bắp cua gà xé', 'Gỏi tiến vua tôm thịt', 'Mực hấp gừng', 'Diêu hồng chiên xù', 'Lẩu thái hải sản chua cay', 'Trái cây'
    ]) FROM inserted_menus WHERE name = 'Menu 3'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Ốc bưu nhồi thịt', 'Chả giò hải sản', 'Giò heo nấu giả cầy', 'Lá xách bò hấp tía tô', 'Lẩu ếch lá giang + bún', 'Trái cây thập cẩm'
    ]) FROM inserted_menus WHERE name = 'Menu 4'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Chả bò gân + Nai nướng lá lốt', 'Gỏi ngó sen tôm thịt', 'Heo rừng xào lăn', 'Bò nấu tiêu xanh', 'Lẩu thái hải sản', 'Rau câu'
    ]) FROM inserted_menus WHERE name = 'Menu 5'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Soup hải sản', 'Gỏi ngó sen tôm thịt', 'Bò xào lăn + Bánh mì', 'Gà hấp lá chanh – Xôi', 'Lẩu cá diêu hồng - Bún', 'Nho mỹ'
    ]) FROM inserted_menus WHERE name = 'Menu 6'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Chả giò sầu riêng + Tôm lăn bột chiên cốm', 'Gỏi nai bóp thấu + Bánh phồng', 'Mực xào sa tế', 'Bò né', 'Lẩu nấm hải sản', 'Trái cây'
    ]) FROM inserted_menus WHERE name = 'Menu 7'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Soup cua', 'Khai vị 2 món: Chả giò hải sản + Gỏi sen tôm thịt và bánh phồng', 'Tôm sú hấp bia', 'Tai tượng chiên xù', 'Lẩu thập cẩm', 'Rau câu dừa'
    ]) FROM inserted_menus WHERE name = 'Menu 8'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Tôm chiên cốm xanh + Cá trứng chiên giòn', 'Bò né', 'Tai tượng chiên xù', 'Bò nấu tiêu xanh', 'Lẩu khổ qua cá thác lác', 'Trái cây'
    ]) FROM inserted_menus WHERE name = 'Menu 9'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Soup bắp cua gà xé', 'Khai vị 2 món: Tôm lăn bột chiên giòn + Mực lăn bột chiên cốm', 'Gà bó xôi chiên', 'Bò né', 'Lẩu thái hải sản', 'Rau câu lá dứa'
    ]) FROM inserted_menus WHERE name = 'Menu 10'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Nộm tái heo', 'Cá lóc chiên xù', 'Vịt nấu giả cầy', 'Mực trứng hấp hành gừng', 'Giò heo nấu măng', 'Nho mỹ'
    ]) FROM inserted_menus WHERE name = 'Menu 11'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Gỏi bò cải mầm', 'Mực ống hấp hành gừng', 'Xách bò nhúng mẻ', 'Cá chẻm sốt chua ngọt', 'Vịt nấu xào măng + bún', 'Trái cây'
    ]) FROM inserted_menus WHERE name = 'Menu 12'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Dê tái chanh', 'Ếch chiên nước mắm', 'Cá lóc hấp bầu', 'Mực hấp hành gừng', 'Lẩu gà ác tiềm thuốc bắc + Mì trứng', 'Bánh lăng'
    ]) FROM inserted_menus WHERE name = 'Menu 13'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Chả giò cuộn tôm + Cá trứng chiên giòn', 'Gà quay + Xôi chiên phồng', 'Bò tái chanh', 'Giò heo muối chiên giòn', 'Lẩu gà lá giang', 'Trái cây'
    ]) FROM inserted_menus WHERE name = 'Menu 14'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Nộm bò tơ', 'Chả cá thác lác hấp cải xanh', 'Tôm sú rang tỏi', 'Cá lóc hấp bầu', 'Lẩu gà lá giang + Bún', 'Rau câu thập cẩm'
    ]) FROM inserted_menus WHERE name = 'Menu 15'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Bò cuộn Phô mai + Mực chiên giòn', 'Tôm rang me', 'Bò tái chanh', 'Nai né', 'Lẩu cá kèo', 'Nhãn thái'
    ]) FROM inserted_menus WHERE name = 'Menu 16'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Nộm bò tơ', 'Cá chẻm hấp', 'Gà hấp mắm nhĩ', 'Bắp bò hấp cải chua', 'Lẩu thác lác', 'Trái cây'
    ]) FROM inserted_menus WHERE name = 'Menu 17'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Tôm chiên cốm + Càng ghẹ nhúng mè', 'Mực hấp hành gừng', 'Gà quay xôi chiên', 'Bò nấu tiêu xanh', 'Lẩu thác lác khổ qua', 'Trái cây thập cẩm'
    ]) FROM inserted_menus WHERE name = 'Menu 18'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Tôm chiên cốm + Bò nướng salad Nga', 'Mực hấp gừng', 'Gà bó xôi chiên', 'Bò nấu tiêu xanh', 'Lẩu thác lác khổ qua', 'Trái cây'
    ]) FROM inserted_menus WHERE name = 'Menu 19'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Bò nướng salad Nga + Chả cá thác lác chiên', 'Tôm rang me', 'Gà quay', 'Nai né', 'Lẩu thái', 'Nho mỹ'
    ]) FROM inserted_menus WHERE name = 'Menu 20'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Gỏi bò tái chanh', 'Dê nhúng dấm', 'Gà ta xé phay', 'Tôm sú ủ muối HongKong', 'Lẩu dê', 'Nhãn thái'
    ]) FROM inserted_menus WHERE name = 'Menu 21'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Bò trộn cải mầm', 'Dê nhúng mẻ', 'Mực hấp', 'Diêu hồng chiên xù', 'Lẩu thái hải sản chua cay', 'Rau câu dừa'
    ]) FROM inserted_menus WHERE name = 'Menu 22'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Soup măng tây cua', 'Khai vị 2 món: Chả giò sầu riêng + Mực chiên giòn', 'Mực hấp hành gừng', 'Tôm sú hấp bia', 'Nai né', 'Lẩu thái hải sản', 'Nho mỹ'
    ]) FROM inserted_menus WHERE name = 'Menu 23'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Gỏi ngó sen bao tử + Mực lăn cốm xanh', 'Bò né', 'Tôm lăn bột', 'Mực hấp hành gừng', 'Bò tiêu xanh', 'Lẩu cá kèo', 'Bánh Flan'
    ]) FROM inserted_menus WHERE name = 'Menu 24'
    UNION ALL
    SELECT id, unnest(ARRAY[
        'Khai vị 2 món: Gỏi ngó sen bao tử + Mực lăn cốm xanh', 'Nai né', 'Gà hấp lá chanh + Xôi', 'Tôm sú hấp bia', 'Mực hấp hành gừng', 'Lẩu cá kèo + Bún', 'Bánh Flan'
    ]) FROM inserted_menus WHERE name = 'Menu 25'
) items;

-- Update dish_count correctly
UPDATE combo_menus
SET dish_count = (SELECT COUNT(*) FROM combo_menu_items WHERE combo_menu_id = combo_menus.id);

-- Link menu_item_id in combo_menu_items if matching item exists in menu_items
UPDATE combo_menu_items cmi
SET menu_item_id = mi.id
FROM menu_items mi
WHERE LOWER(TRIM(cmi.item_name)) = LOWER(TRIM(mi.name));

-- ============================================
-- 5. Insert Banquet Services
-- ============================================

INSERT INTO banquet_services (name, slug, icon, price, sort_order, description) VALUES
('Khung rạp', 'khung-rap', '🏗️', 1000000, 1, 'Rạp cưới / rạp tiệc đầy đủ bàn ghế'),
('MC', 'mc', '🎤', 1000000, 2, 'MC dẫn chương trình chuyên nghiệp'),
('Dàn nhạc', 'dan-nhac', '🎵', 1000000, 3, 'Ban nhạc acoustic / DJ'),
('Sân khấu', 'san-khau', '🎬', 1000000, 4, 'Sân khấu + backdrop + ánh sáng'),
('Trang trí sân khấu', 'trang-tri-san-khau', '🌟', 1000000, 5, 'Trang trí sân khấu chuyên nghiệp'),
('Phông bạt', 'phong-bat', '🎪', 1000000, 6, 'Phông bạt trang trí tiệc'),
('Trang trí cổng', 'trang-tri-cong', '🚪', 1000000, 7, 'Trang trí cổng chào tiệc'),
('Chụp ảnh', 'chup-anh', '📸', 1000000, 8, 'Ekip chụp ảnh sự kiện')
ON CONFLICT (slug) DO UPDATE SET
    name = EXCLUDED.name,
    icon = EXCLUDED.icon,
    price = EXCLUDED.price,
    sort_order = EXCLUDED.sort_order,
    description = EXCLUDED.description;

-- ============================================
-- 6. Insert Galleries & Gallery Images
-- ============================================

INSERT INTO galleries (id, title, category, description, cover_image) VALUES
(1, 'Tiệc cưới Việt Lâm & Thùy Trang', 'wedding', 'Lễ tân hôn 16 bàn gần gũi và thơ mộng của anh Việt Lâm và chị Thùy Trang vào một buổi sáng trưa nắng dịu nhẹ ở Cây Da.', '/images/gallery/tiec_cuoi_Viet_Lam_&_Thuy_Trang_cover_page.jpg'),
(2, 'Sinh Nhật Bé Đăng Khoa', 'birthday', 'Tiệc sinh nhật tròn 1 tuổi ấm cúng tràn ngập sắc màu và niềm vui của bé Đăng Khoa.', '/images/gallery/sinh_nhat_be_Dang_Khoa_2.jpg'),
(3, 'Tiệc tân gia anh Long & chị Quế', 'housewarming', 'Tiệc tân gia 15 bàn, thực đơn đặc biệt thịnh soạn mừng ngôi nhà mới khang trang cho 2 anh chị.', '/images/gallery/tiec_tan_gia_anh_Long_&_chi_Que_1.jpg'),
(4, 'Tiệc tân gia anh Toản & chị Tình', 'housewarming', 'Tiệc tân gia ấm cúng mừng ngôi nhà mới của anh Toản và chị Tình với thực đơn đậm đà trọn vị.', '/images/gallery/tiec_tan_gia_anh_Toan_&_chi_Tinh_cover.jpg'),
(5, 'Tiệc tân gia gia đình Ngọc Tin & Phương Thảo', 'housewarming', 'Không gian tiệc mừng tân gia sang trọng, ngập tràn tiếng cười và niềm vui của gia đình Ngọc Tín & Phương Thảo.', '/images/gallery/tiec_tan_gia_gia_dinh_Ngoc_Tin_&_Phuong_Thao_cover_page.jpg'),
(6, 'Sinh Nhật Bé Hạ Nhi', 'birthday', 'Tiệc thôi nôi ngọt ngào, đáng yêu với không gian trang trí rực rỡ sắc màu dành tặng bé Hạ Nhi.', '/images/gallery/sinh_nhat_be_Ha_Nhi_cover_page.jpg'),
(7, 'Tiệc cưới Lễ Vu Quy', 'wedding', 'Lễ vu quy trang trọng, ngập tràn hạnh phúc và lời chúc phúc của gia đình hai họ.', '/images/gallery/le_vu_quy_cover_page.jpg')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    category = EXCLUDED.category,
    description = EXCLUDED.description,
    cover_image = EXCLUDED.cover_image;

-- Reset identity sequence for galleries
SELECT setval('galleries_id_seq', (SELECT COALESCE(MAX(id), 1) FROM galleries));

INSERT INTO gallery_images (gallery_id, image_url, caption, sort_order) VALUES
-- 1. Tiệc cưới Việt Lâm & Thùy Trang (id: 1)
(1, '/images/gallery/tiec_cuoi_Viet_Lam_&_Thuy_Trang_1.jpg', 'Khoảnh khắc rạng rỡ của cô dâu và chú rể trong ngày tân hôn', 1),
(1, '/images/gallery/tiec_cuoi_Viet_Lam_&_Thuy_Trang_2.jpg', 'Không gian tiệc cưới ấm cúng và gần gũi cùng quan khách', 2),
(1, '/images/gallery/tiec_cuoi_Viet_Lam_&_Thuy_Trang_3.jpg', 'Bàn tiệc được bài trí tinh tế, chu đáo', 3),
(1, '/images/gallery/tiec_cuoi_Viet_Lam_&_Thuy_Trang_4.jpg', 'Gia đình hai họ và bạn bè chung vui nâng ly chúc phúc', 4),
(1, '/images/gallery/tiec_cuoi_Viet_Lam_&_Thuy_Trang_5.jpg', 'Nụ cười hạnh phúc lưu giữ kỷ niệm ngày trọng đại', 5),

-- 2. Sinh Nhật Bé Đăng Khoa (id: 2)
(2, '/images/gallery/sinh_nhat_be_Dang_Khoa_1.jpg', 'Không gian tiệc sinh nhật thôi nôi rực rỡ sắc màu', 1),
(2, '/images/gallery/sinh_nhat_be_Dang_Khoa_2.jpg', 'Khoảnh khắc đáng yêu và nụ cười rạng rỡ của bé Đăng Khoa', 2),

-- 3. Tiệc tân gia anh Long & chị Quế (id: 3)
(3, '/images/gallery/tiec_tan_gia_anh_Long_&_chi_Que_1.jpg', 'Không gian tiệc tân gia khang trang, ấm cúng tại tư gia', 1),
(3, '/images/gallery/tiec_tan_gia_anh_Long_&_chi_Que_2.jpg', 'Bàn tiệc thịnh soạn thơm ngon phục vụ quan khách', 2),
(3, '/images/gallery/tiec_tan_gia_anh_Long_&_chi_Que_3.jpg', 'Người thân và bạn bè nâng ly chúc mừng gia chủ an khang', 3),

-- 4. Tiệc tân gia anh Toàn & chị Tình (id: 4)
(4, '/images/gallery/tiec_tan_gia_anh_Toan_&_chi_Tinh_1.jpg', 'Không gian tiệc tân gia rộn ràng niềm vui mừng nhà mới', 1),
(4, '/images/gallery/tiec_tan_gia_anh_Toan_&_chi_Tinh_2.jpg', 'Bàn tiệc đãi khách được chuẩn bị chu đáo, tinh tươm', 2),
(4, '/images/gallery/tiec_tan_gia_anh_Toan_&_chi_Tinh_3.jpg', 'Gia đình sum vầy cùng quan khách trong ngày vui', 3),
(4, '/images/gallery/tiec_tan_gia_anh_Toan_&_chi_Tinh_4.jpg', 'Khoảnh khắc lưu niệm đáng nhớ của buổi tiệc tân gia', 4),

-- 5. Tiệc tân gia gia đình Ngọc Tín & Phương Thảo (id: 5)
(5, '/images/gallery/tiec_tan_gia_gia_dinh_Ngoc_Tin_&_Phuong_Thao_1.jpg', 'Không gian rạp tiệc tân gia sang trọng và thoáng đãng', 1),
(5, '/images/gallery/tiec_tan_gia_gia_dinh_Ngoc_Tin_&_Phuong_Thao_2.jpg', 'Bàn tiệc tròn chỉn chu đón tiếp bà con, lối xóm và bạn bè', 2),
(5, '/images/gallery/tiec_tan_gia_gia_dinh_Ngoc_Tin_&_Phuong_Thao_3.jpg', 'Thực đơn tiệc đa dạng với các món ăn nóng hổi', 3),
(5, '/images/gallery/tiec_tan_gia_gia_dinh_Ngoc_Tin_&_Phuong_Thao_4.jpg', 'Gia đình rạng rỡ đón khách quý đến chung vui', 4),
(5, '/images/gallery/tiec_tan_gia_gia_dinh_Ngoc_Tin_&_Phuong_Thao_5.jpg', 'Không khí đầm ấm, thân tình xuyên suốt buổi tiệc', 5),
(5, '/images/gallery/tiec_tan_gia_gia_dinh_Ngoc_Tin_&_Phuong_Thao_6.jpg', 'Kỷ niệm đẹp ngày mừng tân gia khởi sắc vạn sự hanh thông', 6),

-- 6. Sinh Nhật Bé Hạ Nhi (id: 6)
(6, '/images/gallery/sinh_nhat_be_Ha_Nhi_1.jpg', 'Backdrop sinh nhật bé Hạ Nhi rực rỡ và dễ thương', 1),
(6, '/images/gallery/sinh_nhat_be_Ha_Nhi_2.jpg', 'Khoảnh khắc đón tuổi mới ngọt ngào bên gia đình thân yêu', 2),

-- 7. Tiệc cưới Lễ Vu Quy (id: 7)
(7, '/images/gallery/le_vu_quy_1.jpg', 'Không gian lễ vu quy trang nghiêm, ngập tràn sắc đỏ may mắn', 1),
(7, '/images/gallery/le_vu_quy_2.jpg', 'Bàn tiệc cưới ấm cúng chào đón quan khách hai họ', 2),
(7, '/images/gallery/le_vu_quy_3.jpg', 'Khoảnh khắc thiêng liêng và xúc động trong ngày xuất giá', 3),
(7, '/images/gallery/le_vu_quy_4.jpg', 'Nụ cười rạng ngời của cô dâu cùng người thân và bạn bè', 4);
