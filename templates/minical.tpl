{* rel="nofollow" on every date-navigation link below - each one generates a new, never-repeating
   todate= URL, so a crawler that follows them (rather than just rendering the widget) walks an
   effectively infinite chain of next-month/next-day links. Found live via timedb's own access log:
   two SEO-backlink crawlers alone had racked up ~300k distinct todate= values. *}
{strip}
{assign var=calendar_url value="`$baseCalendarUrl`?todate="}
{assign var=calendar_day_url value="`$baseCalendarUrl`?view_mode=day&amp;todate="}
<table class="minical" border="0" cellpadding="1" cellspacing="1">
	<tr>
		<th class="month odd" colspan="7">
    			{$month_name}&nbsp;{$year}
		</th>
	</tr>
	<tr>
		<td colspan="3" class="last">
			<a href="{$calendar_url}{$last_month}" rel="nofollow"> &lt;&nbsp;&lt; </a>
		</td>
		<td colspan="4" class="next">
			<a href="{$calendar_url}{$next_month}" rel="nofollow"> &gt;&nbsp;&gt; </a>
		</td>
	</tr>
	<tr>
		{section name="dow" loop=$dow_abbrevs}
			<th class="dow">{$dow_abbrevs[dow]}</th>
		{/section}
	</tr>
	{section name="row" loop=$calendar}
		<tr>
			{section name="col" loop=$calendar[row]}
			        {assign var="date" value=$calendar[row][col]}
					<td class="day {cycle name=daycolor values="even,odd"}{if $date.today} selected{/if}{if $date.dim} dim{/if}">
						<a href="{$calendar_day_url}{$date.time}" rel="nofollow">
							{$date.time|date_format:"%e"}
						</a>
					</td>
			{/section}
		</tr>
	{/section}
	<tr>
		<td class="today odd" colspan="7">
			<a href="{$calendar_url}{$today}" rel="nofollow">Today</a>
		</td>
	</tr>
</table>
{/strip}
