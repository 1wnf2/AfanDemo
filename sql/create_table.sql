create database if not exists afan1;
use afan1;
-- 用户表
-- 用户表（对应Java实体@Table(name = "t_user")，修改表名及字段映射）
create table if not exists t_user
(
    f_id          varchar(50)                          not null comment '主键ID(UUID)',
    account       varchar(20)                          not null comment '用户账号(必填，长度3~20位，只允许数字字母下划线，唯一)',
    password      varchar(40)                          not null comment '用户密码（必填，长度8~16位，只允许字母数字下划线，密文存储）',
    name          varchar(20)                          not null comment '姓名：必填',
    sex           char(2)                              default null comment '性别：男/女',
    birthday      varchar(20)                          default null comment '生日：日期格式',
    id_card       varchar(18)                          default null comment '身份证号：非必填',
    f_create_time bigint                               not null comment '创建时间(时间戳)',
    f_update_time bigint                               not null comment '更新时间(时间戳)',
    parent_id     varchar(50)                          not null default '0'comment '父节点ID，树状结构用，顶级节点为0',
    primary key (f_id),
    UNIQUE KEY uk_account (account)
)  comment '用户实体表' collate = utf8mb4_unicode_ci;

use afan1;
drop table if exists t_user;

SELECT account, name, parent_id FROM t_user WHERE parent_id = '0';