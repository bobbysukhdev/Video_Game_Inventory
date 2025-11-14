
create table Games (
game_id int primary key, 
Title varchar(100) not null,
Release_date date);

insert into Games (game_id,Title, Release_date)
values ('1','Pong','19-11-1972');

select * from Games

delete from games 
where game_id = 1




create table Players (
player_id int primary key,
username varchar(100),
email varchar(100),
g_id int,
foreign key (g_id) references games (game_id));




create table In_Game_Items (
item_id int,
item_name VARCHAR(100),
item_type VARCHAR(50),
base_cost INT,
foreign key (item_id) References Games (game_id));



create table Player_Game_Library (
plyr_id int,
purchase_date date,
hours_played int,
Game_id int,
foreign key (plyr_id) References Players (player_id),
foreign key (game_id) References games (game_id));



create table player_item_inventory(
inventory_id int,
player_id int,
item_id int,
quantity int,
aquisition_method varchar(100),
foreign key (player_id) References Players (player_id));


create table game_updates(
update_id int primary key,
game_id int,
release_date date,
foreign key (game_id) references games (game_id));
