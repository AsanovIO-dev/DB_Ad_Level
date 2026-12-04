do $$
begin

    -- факты по продажам
    begin
        create sequence seq_fact_sales;

        create table fact_sales
        (
            id bigint primary key default nextval('public.seq_fact_sales'),
            time_id int not null,
            company_id bigint,
            storage_id bigint,
            product_id bigint not null,
            range_id bigint,
            quantity numeric(18, 4),
            amount numeric(18, 2),
            date_add timestamp default now()
        );

        alter table fact_sales add constraint fk_fact_sales_time foreign key (time_id) references public.metric_time(id);
        alter table fact_sales add constraint fk_fact_sales_storage foreign key (storage_id) references public.dim_storages(id);
        alter table fact_sales add constraint fk_fact_sales_product foreign key (product_id) references public.dim_products(id);
        alter table fact_sales add constraint fk_fact_sales_range foreign key (range_id) references public.dim_ranges(id);

        comment on table fact_sales is 'факты: продажи';
        comment on column fact_sales.id is 'код';
        comment on column fact_sales.time_id is 'код временной отметки';
        comment on column fact_sales.company_id is 'код организации в базе front';
        comment on column fact_sales.storage_id is 'код склада';
        comment on column fact_sales.product_id is 'код продукции';
        comment on column fact_sales.range_id is 'код единицы измерения';
        comment on column fact_sales.quantity is 'количество';
        comment on column fact_sales.amount is 'сумма';

        comment on constraint fk_fact_sales_time on public.fact_sales is 'внешний ключ на таблицу времени';
        comment on constraint fk_fact_sales_storage on public.fact_sales is 'внешний ключ на таблицу складов';
        comment on constraint fk_fact_sales_product on public.fact_sales is 'внешний ключ на таблицу продукции';
        comment on constraint fk_fact_sales_range on public.fact_sales is 'внешний ключ на таблицу единиц измерения';
    end;



    -- факты по персоналу
    begin
        create sequence seq_fact_personnel;

        create table fact_personnel
        (
            id bigint primary key default nextval('public.seq_fact_personnel'),
            time_id int not null,
            personnel_id bigint not null,
            job_id text,
            shifts_count int,
            worked_hours numeric(18, 2),
            date_add timestamp default now()
        );

        alter table fact_personnel add constraint fk_fact_personnel_time foreign key (time_id) references public.metric_time(id);
        alter table fact_personnel add constraint fk_fact_personnel_personnel foreign key (personnel_id) references public.dim_personnel(id);

        comment on table fact_personnel is 'факты: работа персонала';
        comment on column fact_personnel.id is 'код';
        comment on column fact_personnel.time_id is 'код временной отметки';
        comment on column fact_personnel.personnel_id is 'код сотрудника';
        comment on column fact_personnel.job_id is 'код должности в отчете';
        comment on column fact_personnel.shifts_count is 'количество смен';
        comment on column fact_personnel.worked_hours is 'отработанные часы';

        comment on constraint fk_fact_personnel_time on public.fact_personnel is 'внешний ключ на таблицу времени';
        comment on constraint fk_fact_personnel_personnel on public.fact_personnel is 'внешний ключ на таблицу сотрудников';
    end;


end
$$;