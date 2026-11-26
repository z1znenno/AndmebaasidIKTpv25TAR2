create database transaktsioonid;

use transaktsioonid;

create table tblPhysicalAddress
(
	AddressId int primary key identity(1,1),
	EmployeeNumber int,
	HouseNumber varchar(3),
	StreetAddress varchar(30),
	City varchar(10),
	PostalCode varchar(6)
);

create table tblMailingAddress
(
	AddressId int primary key identity(1,1),
	EmployeeNumber int,
	HouseNumber varchar(3),
	StreetAddress varchar(30),
	City varchar(10),
	PostalCode varchar(6)
);

insert into tblMailingAddress(EmployeeNumber, HouseNumber, StreetAddress, City, PostalCode)
values(101, '#10', 'King Street', 'LONDOON', 'CR27DW');

insert into tblPhysicalAddress(EmployeeNumber, HouseNumber, StreetAddress, City, PostalCode)
values(101, '#10', 'King Street', 'LONDOON', 'CR27DW');

select * from tblMailingAddress;
select * from tblPhysicalAddress;

alter procedure spUpdateAddress
as
begin
	begin try
		begin transaction
			update tblMailingAddress set City = 'LONDON1'
			where AddressId = 1 and EmployeeNumber = 101;

			update tblPhysicalAddress set City = 'LONDONhofdjkjfghdscfds'
			where AddressId = 1 and EmployeeNumber = 101;
			select * from tblMailingAddress;
			select * from tblPhysicalAddress;
			print 'Kõik hästi'

		Commit
	end try
	begin catch
		rollback;
		select * from tblMailingAddress;
		select * from tblPhysicalAddress;
		print 'Meil on probleem'
	end catch
end

select * from konto;


create procedure ulekanne
@kust int,
@kuhu int,
@mitu int
as
begin
	BEGIN TRY
		BEGIN TRANSACTION;

		UPDATE konto SET saldo = saldo - @mitu WHERE konto_id = @kust; 
		UPDATE konto SET saldo = saldo + @mitu WHERE konto_id = @kuhu;

		select * from konto;

		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
			select * from konto;
	END CATCH;
end

exec ulekanne 3, 1, 30;


create table kasutaja
(
	kasutaja_id int primary key identity(1,1),
	kasutaja_nimi varchar(25) not null,
	parool char(10) not null
);
select * from kasutaja;

insert into kasutaja(kasutaja_nimi, parool)
values('Oleg', 'testik');

select * from kasutaja;

create procedure UusParool
@uusParool varchar(30),
@id int
as 
begin 
	begin try
		begin transaction
			update kasutaja set parool = @uusParool where kasutaja_id = @id;
			
			select * from kasutaja;
		commit transaction
	end try
	begin catch
		rollback transaction
		select * from kasutaja;
	end catch
end


exec UusParool 'tere ema', 1;
