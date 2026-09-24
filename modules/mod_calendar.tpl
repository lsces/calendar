{* rel="nofollow" on every date-navigation link below - each one generates a new, never-repeating
   todate= URL (SCRIPT_NAME means this module's links point back at whatever page it's embedded on,
   e.g. /wiki/index.php?todate=... when shown as a wiki sidebar widget), so a crawler that follows
   them walks an effectively infinite chain of next-month/next-day links. Found live via timedb's
   own access log: two SEO-backlink crawlers alone had racked up ~300k distinct todate= values. *}
{strip}
{bitmodule title="$moduleTitle" name="calendar"}
	<table class="caltable">
		<caption>{$modCalNavigation.focus_date|date_format:"%B %Y"}</caption>
		<tr>
			<td style="text-align:left;">
				<a href="{$smarty.server.SCRIPT_NAME}?todate={$modCalNavigation.before.year}&amp;{$url_string}" title="{$modCalNavigation.before.year|bit_long_date}" rel="nofollow">&laquo;{tr}y{/tr}</a>
			</td>
			<td style="text-align:left;">
				<a href="{$smarty.server.SCRIPT_NAME}?todate={$modCalNavigation.before.month}&amp;{$url_string}" title="{$modCalNavigation.before.month|bit_long_date}" rel="nofollow">&laquo;{tr}m{/tr}</a><br />
			</td>

			<td colspan="3" style="text-align:center;">
				<a href="{$smarty.server.SCRIPT_NAME}?todate={$smarty.now}&amp;{$url_string}" title="{$smarty.now|bit_long_date}" rel="nofollow">{tr}Today{/tr}</a>
			</td>

			<td style="text-align:right;">
				<a href="{$smarty.server.SCRIPT_NAME}?todate={$modCalNavigation.after.month}&amp;{$url_string}" title="{$modCalNavigation.after.month|bit_long_date}" rel="nofollow">{tr}m{/tr}&raquo;</a><br />
			</td>
			<td style="text-align:right;">
				<a href="{$smarty.server.SCRIPT_NAME}?todate={$modCalNavigation.after.year}&amp;{$url_string}" title="{$modCalNavigation.after.year|bit_long_date}" rel="nofollow">{tr}y{/tr}&raquo;</a>
			</td>
		</tr>

		<tr>
			{foreach from=$dayNames item=name}
				<th style="width:14%">{$name|truncate:"1":""}</th>
			{/foreach}
		</tr>

		{foreach from=$modCalMonth item=week}
			<tr>
				{foreach from=$week item=day}
					{if $day.day|date_format:"%m" eq $modCalNavigation.focus_month}
						{cycle values="odd,even" print=false advance=false}
					{else}
						{cycle values="notmonth" print=false advance=false}
					{/if}

					<td class="calday{if $day.day eq $navigation.today} highlight{/if} {cycle}">
						{if $day.day|date_format:"%m" eq $modCalNavigation.focus_month}
							{if $day.day eq $modCalNavigation.focus_date}<strong>{/if}
							<a href="{$smarty.const.CALENDAR_PKG_URL}index.php?todate={$day.day}&amp;{$url_string}" rel="nofollow">{$day.day|cal_date_format:"%d"}</a>
							{if $day.day eq $modCalNavigation.focus_date}</strong>{/if}
						{else}
							&nbsp;
						{/if}
					</td>
				{/foreach}
			</tr>
		{/foreach}
	</table>
{/bitmodule}
{/strip}
