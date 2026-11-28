do $$
begin

	-- Очистка
	begin
		drop table if exists fact_purchases cascade;
		drop sequence if exists seq_fact_purchases cascade;
	end;
	


	-- Таблица фактора
	begin
		create sequence seq_fact_purchases;
		
		create table fact_purchases
	    (
	        id bigint default nextval('public.seq_fact_purchases') not null,
	        time_id int not null,
	        vendor_id bigint not null, 
	        category_id bigint not null, 
	        range_id bigint not null,
	        product_id bigint not null,
	        nomenclature_id bigint not null, 
	        nomenclature_group_id bigint not null,
	        amount numeric(18, 2)not null, 
	        quantity numeric(18, 4) not null,
	        date_add timestamp default now() not null			
		);

		comment on table fact_purchases is 'Таблица факты: закупка продукции';
		comment on column fact_purchases.id is 'Код';
		comment on column fact_purchases.time_id is 'Код временного отрезка';
		comment on column fact_purchases.vendor_id is 'Код поставщика';
		comment on column fact_purchases.category_id is 'Код категории';
		comment on column fact_purchases.range_id is 'Код единицы измерения';
		comment on column fact_purchases.product_id is 'Код продукта';
		comment on column fact_purchases.nomenclature_id is 'Код номенклатуры';
		comment on column fact_purchases.nomenclature_group_id is 'Код группы номенклатуры';
		comment on column fact_purchases.amount is 'Сумма';
		comment on column fact_purchases.date_add is 'Дата вставки';
		comment on column fact_purchases.quantity is 'Количество';
	end;
	


	-- Ключи связи с ресурсами 
	begin
		alter table fact_purchases add constraint pk_fact_purchases primary key (id);
	
		alter table fact_purchases add constraint fk_fact_purchases_time
			foreign key (time_id) references public.metric_time (id);
	
		alter table fact_purchases add constraint fk_fact_purchases_vendor
			foreign key (vendor_id) references public.dim_vendors (id);
	
		alter table fact_purchases add constraint fk_fact_purchases_category
			foreign key (category_id) references public.dim_categories (id);
	
		alter table fact_purchases add constraint fk_fact_purchases_range
			foreign key (range_id) references public.dim_ranges (id);
	
		alter table fact_purchases add constraint fk_fact_purchases_product
			foreign key (product_id) references public.dim_products (id);
		
		comment on constraint pk_fact_purchases on fact_purchases is 'Первичный ключ факта закупки';
		comment on constraint fk_fact_purchases_time on fact_purchases is 'Связь факта закупки с ресурсом времени';
		comment on constraint fk_fact_purchases_vendor on fact_purchases is 'Связь факта закупки с ресурсом поставщиков';
		comment on constraint fk_fact_purchases_category on fact_purchases is 'Связь факта закупки с ресурсом категорий';
		comment on constraint fk_fact_purchases_range on fact_purchases is 'Связь факта закупки с ресурсом единиц измерения';
		comment on constraint fk_fact_purchases_product on fact_purchases is 'Связь факта закупки с ресурсом продуктов';
	end;
end
$$
