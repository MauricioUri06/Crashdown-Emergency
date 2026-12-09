function c_check_used()
{
	if(ds_list_find_index(global.list_used,id) != -1)
	{
		event_perform(ev_other,ev_user1);
	}
}