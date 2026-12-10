/// @description Reset

// buscar el inicio -----------------
start_x = 0;
start_y = 0;

for(var j = 0; j < rows; j++)
{
	for(var i = 0; i < cols; i++)
	{
		visited[i][j] = 0;
		
		if(grid[i][j] == 2)
		{
			start_x = i;
			start_y = j;
		}
	}
}

head_x = start_x;
head_y = start_y;
visited[head_x][head_y] = 1;

color = "white";
dir = -1;
next_dir = -1;

ds_list_clear(list_x);
ds_list_clear(list_y);
ds_list_clear(list_color);
ds_list_add(list_x, head_x);
ds_list_add(list_y, head_y);
ds_list_add(list_color, color);

state = "ready";
