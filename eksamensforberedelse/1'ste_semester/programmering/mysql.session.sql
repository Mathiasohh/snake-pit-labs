select artist, count(year) as album_count
from albums
where year < 1990
group by artist
having album_count >= 2
