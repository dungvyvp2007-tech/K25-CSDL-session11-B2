delimiter //

create procedure addInventory(
	in p_item_id int,
    in p_quantity int
)
begin
	update inventory
    set stock_quantity = stock_quantity + p_quantity
    where item_id = p_item_id;
end //

delimiter ;

call addInventory(10, -100);

-- vì chưa xét điều kiện hàng < 0 nên sẽ bị hiểu thành giảm 100 hàng.. 

DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    ELSE
        SELECT 'Lỗi: Số lượng thêm vào phải là số dương!' AS ErrorMessage;
    END IF;
END //

DELIMITER ;

call AddInventory(10, 5);
