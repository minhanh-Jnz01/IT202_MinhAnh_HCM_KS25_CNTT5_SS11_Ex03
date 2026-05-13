USE RikkeiClinicDB;
DROP PROCEDURE caculate_final_total;
delimiter //
create procedure caculate_final_total(in total_cost decimal(18, 2), in patient_type varchar(50), 
							out final_total decimal(18, 2), out massage varchar(100))
begin
	if total_cost < 0 then
		set final_total = 0;
		set massage = 'Lỗi: Chi phí không hợp lệ';
	else 
		if patient_type = 'BHYT' then
        set final_total = total_cost * 0.2;
        elseif patient_type = 'VIP' then
        set final_total = total_cost * 0.9;
        elseif patient_type = 'THUONG' then
        set final_total = total_cost;
        else set final_total = total_cost;
		end if;
		set massage = 'Đã tính toán xong';
    end if;
end //
delimiter ;

CALL caculate_final_total(1000000, 'VIP', @total, @msg);
SELECT @total, @msg;

CALL caculate_final_total(1820000, 'THUONG', @total, @msg);
SELECT @total, @msg;

CALL caculate_final_total(2200000, 'BHYT', @total, @msg);
SELECT @total, @msg;

