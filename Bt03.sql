-- sửa code --
SELECT 
    driver_id,
    driver_name,
    status,
    trust_score,
    distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80
ORDER BY 
    distance_km ASC,      -- gần nhất lên đầu
    trust_score DESC;     -- cùng khoảng cách thì ưu tiên điểm cao hơn
    
-- status = 'AVAILABLE'
-- Chỉ lấy tài xế đang hoạt động
-- trust_score >= 80
-- Lọc tài xế đủ độ uy tín 
-- ORDER BY distance_km ASC
-- Ưu tiên tài xế gần quán nhất 
-- ORDER BY trust_score DESC
-- Nếu cùng khoảng cách, tài xế uy tín hơn sẽ được ưu tiên