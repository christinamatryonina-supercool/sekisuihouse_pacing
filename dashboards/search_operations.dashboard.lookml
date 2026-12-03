---
- dashboard: search_operations
  title: "Sekisui House · Search Operations"
  description: "Port of the Data Studio 'Search Template' report — pages Pacing, DUMP and DUMP 2 (WoW Overview + Docs)."
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  refresh: 12 hours

  tabs:
  - name: Pacing
    label: Pacing
  - name: Dump
    label: Dump Tables
  - name: WoW
    label: WoW Overview
  - name: Docs
    label: Campaign & Budget

  # ===========================================================================
  # Filter bar
  # ===========================================================================
  filters:

  - name: Account
    title: Account
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: []
    field: sekisuihouse_pacing_looker_dtable.account

  - name: Date Range
    title: Date Range
    type: field_filter
    default_value: 30 days
    allow_multiple_values: true
    required: false
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: []
    field: sekisuihouse_pacing_looker_dtable.date_date

  - name: Segment 1
    title: Segment 1
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: [Account]
    field: sekisuihouse_pacing_looker_dtable.segment_1
    ui_config:
      type: dropdown_menu
      display: overflow

  - name: Segment 2
    title: Segment 2
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: [Account]
    field: sekisuihouse_pacing_looker_dtable.segment_2
    ui_config:
      type: dropdown_menu
      display: overflow

  - name: Segment 3
    title: Segment 3
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: [Account]
    field: sekisuihouse_pacing_looker_dtable.segment_3
    ui_config:
      type: dropdown_menu
      display: overflow

  - name: Campaign
    title: Campaign
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: [Account]
    field: sekisuihouse_pacing_looker_dtable.campaign
    ui_config:
      type: dropdown_menu
      display: overflow

  - name: Budget Line Item
    title: Budget Line Item
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: [Account]
    field: sekisuihouse_pacing_looker_dtable.budget_line_item

  - name: Conversion Type
    title: Conversion Type
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: [Account]
    field: sekisuihouse_pacing_looker_dtable.conversion_type

  - name: Select Date Granularity
    title: "Select Date Granularity"
    type: field_filter
    default_value: week
    allow_multiple_values: false
    required: true
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: []
    field: sekisuihouse_pacing_looker_dtable.date_granularity

  - name: Breakdown 1
    title: "Breakdown 1 (rows)"
    type: field_filter
    default_value: brandNonBrand
    allow_multiple_values: false
    required: true
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    listens_to_filters: []
    field: sekisuihouse_pacing_looker_dtable.breakdown_1_selector

  # ===========================================================================
  # Elements
  # ===========================================================================
  elements:

  # ----------------------------------------------------------------- TAB: Pacing
  # NOTE: the Pacing tiles deliberately do NOT listen to "Date Range" so that the
  # pacing curve keeps the full history, exactly like the Data Studio page.
  - name: nav_pacing_0
    type: text
    tab_name: Pacing
    body_text: '<div style="font-family:''Google Sans'',Roboto,Arial,sans-serif;font-size:13px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#3c4043;padding:4px 8px;overflow:hidden;white-space:nowrap;"><img src="https://usercentrics.com/wp-content/uploads/2020/04/Dept.svg?v=efb74c10d9daf4c6" style="height: 24px; vertical-align: middle; margin-right: 8px;" />Search Operations</div>'
    row: 0
    col: 0
    width: 4
    height: 2

  - name: nav_pacing_1
    type: button
    tab_name: Pacing
    rich_content_json: '{"text": "Performance","description": "Performance","href": "/dashboards/sekisuihouse_pacing::search_performance","newTab": false,"alignment": "left","size": "medium","style": "OUTLINED","color": "#3C4043"}'
    row: 2
    col: 0
    width: 4
    height: 1

  - name: nav_pacing_2
    type: button
    tab_name: Pacing
    rich_content_json: '{"text": "Pacing","description": "Pacing","href": "","targetTabName": "Pacing","newTab": false,"alignment": "left","size": "medium","style": "FILLED","color": "#1A73E8"}'
    row: 3
    col: 0
    width: 4
    height: 1

  - name: nav_pacing_4
    type: button
    tab_name: Pacing
    rich_content_json: '{"text": "Dump Tables","description": "Dump Tables","href": "","targetTabName": "Dump","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 4
    col: 0
    width: 4
    height: 1

  - name: nav_pacing_5
    type: button
    tab_name: Pacing
    rich_content_json: '{"text": "WoW Overview","description": "WoW Overview","href": "","targetTabName": "WoW","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 5
    col: 0
    width: 4
    height: 1

  - name: nav_pacing_6
    type: button
    tab_name: Pacing
    rich_content_json: '{"text": "Campaign & Budget","description": "Campaign & Budget","href": "","targetTabName": "Docs","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 6
    col: 0
    width: 4
    height: 1

  - name: pacing_cost_by_bli
    title: "Cost by Budget Line Item"
    tab_name: Pacing
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    type: looker_bar
    fields: [sekisuihouse_pacing_looker_dtable.budget_line_item, sekisuihouse_pacing_looker_dtable.total_cost]
    sorts: [sekisuihouse_pacing_looker_dtable.total_cost desc]
    limit: 12
    show_view_names: false
    show_value_labels: false
    x_axis_gridlines: false
    y_axis_gridlines: true
    legend_position: center
    series_colors:
      sekisuihouse_pacing_looker_dtable.total_cost: "#1a73e8"
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
      Budget Line Item: sekisuihouse_pacing_looker_dtable.budget_line_item
    row: 0
    col: 4
    width: 20
    height: 8

  - name: pacing_cost_trend
    title: "Cost over time"
    tab_name: Pacing
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    type: looker_area
    fields: [sekisuihouse_pacing_looker_dtable.dynamic_date, sekisuihouse_pacing_looker_dtable.total_cost]
    sorts: [sekisuihouse_pacing_looker_dtable.dynamic_date]
    limit: 1000
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    stacking: ''
    point_style: none
    interpolation: linear
    show_value_labels: false
    legend_position: center
    series_colors:
      sekisuihouse_pacing_looker_dtable.total_cost: "#1a73e8"
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
      Budget Line Item: sekisuihouse_pacing_looker_dtable.budget_line_item
      Select Date Granularity: sekisuihouse_pacing_looker_dtable.date_granularity
    row: 8
    col: 0
    width: 24
    height: 8

  - name: pacing_budget_table
    title: "Budget vs Cost"
    tab_name: Pacing
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    type: looker_grid
    fields: [sekisuihouse_pacing_looker_dtable.budget_line_item, sekisuihouse_pacing_looker_dtable.total_budget,
      sekisuihouse_pacing_looker_dtable.total_cost, sekisuihouse_pacing_looker_dtable.budget_utilization]
    sorts: [sekisuihouse_pacing_looker_dtable.total_cost desc]
    limit: 500
    show_view_names: false
    show_row_numbers: false
    show_totals: true
    show_row_totals: false
    table_theme: white
    header_font_size: 12
    rows_font_size: 12
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
      Budget Line Item: sekisuihouse_pacing_looker_dtable.budget_line_item
    row: 16
    col: 0
    width: 24
    height: 8

  # ------------------------------------------------------------------- TAB: DUMP
  - name: nav_dump_0
    type: text
    tab_name: Dump
    body_text: '<div style="font-family:''Google Sans'',Roboto,Arial,sans-serif;font-size:13px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#3c4043;padding:4px 8px;overflow:hidden;white-space:nowrap;"><img src="https://usercentrics.com/wp-content/uploads/2020/04/Dept.svg?v=efb74c10d9daf4c6" style="height: 24px; vertical-align: middle; margin-right: 8px;" />Search Operations</div>'
    row: 0
    col: 0
    width: 4
    height: 2

  - name: nav_dump_1
    type: button
    tab_name: Dump
    rich_content_json: '{"text": "Performance","description": "Performance","href": "/dashboards/sekisuihouse_pacing::search_performance","newTab": false,"alignment": "left","size": "medium","style": "OUTLINED","color": "#3C4043"}'
    row: 2
    col: 0
    width: 4
    height: 1

  - name: nav_dump_2
    type: button
    tab_name: Dump
    rich_content_json: '{"text": "Pacing","description": "Pacing","href": "","targetTabName": "Pacing","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 3
    col: 0
    width: 4
    height: 1

  - name: nav_dump_4
    type: button
    tab_name: Dump
    rich_content_json: '{"text": "Dump Tables","description": "Dump Tables","href": "","targetTabName": "Dump","newTab": false,"alignment": "left","size": "medium","style": "FILLED","color": "#1A73E8"}'
    row: 4
    col: 0
    width: 4
    height: 1

  - name: nav_dump_5
    type: button
    tab_name: Dump
    rich_content_json: '{"text": "WoW Overview","description": "WoW Overview","href": "","targetTabName": "WoW","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 5
    col: 0
    width: 4
    height: 1

  - name: nav_dump_6
    type: button
    tab_name: Dump
    rich_content_json: '{"text": "Campaign & Budget","description": "Campaign & Budget","href": "","targetTabName": "Docs","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 6
    col: 0
    width: 4
    height: 1

  - name: dump_campaign_table
    title: "Campaign dump"
    tab_name: Dump
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    type: looker_grid
    fields: [sekisuihouse_pacing_looker_dtable.breakdown_1, sekisuihouse_pacing_looker_dtable.campaign,
      sekisuihouse_pacing_looker_dtable.total_clicks, sekisuihouse_pacing_looker_dtable.cpc,
      sekisuihouse_pacing_looker_dtable.total_impressions, sekisuihouse_pacing_looker_dtable.total_cost,
      sekisuihouse_pacing_looker_dtable.total_conversions_measure, sekisuihouse_pacing_looker_dtable.conversion_type_count,
      sekisuihouse_pacing_looker_dtable.ctr, sekisuihouse_pacing_looker_dtable.conversion_rate,
      sekisuihouse_pacing_looker_dtable.cpa, sekisuihouse_pacing_looker_dtable.roas]
    sorts: [sekisuihouse_pacing_looker_dtable.total_clicks desc]
    limit: 500
    show_view_names: false
    show_row_numbers: false
    show_totals: true
    show_row_totals: false
    table_theme: white
    header_font_size: 12
    rows_font_size: 12
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Date Range: sekisuihouse_pacing_looker_dtable.date_date
      Segment 1: sekisuihouse_pacing_looker_dtable.segment_1
      Segment 2: sekisuihouse_pacing_looker_dtable.segment_2
      Segment 3: sekisuihouse_pacing_looker_dtable.segment_3
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
      Conversion Type: sekisuihouse_pacing_looker_dtable.conversion_type
      Breakdown 1: sekisuihouse_pacing_looker_dtable.breakdown_1_selector
    row: 4
    col: 0
    width: 24
    height: 16

  # ----------------------------------------------------------- TAB: WoW Overview
  - name: nav_wow_0
    type: text
    tab_name: WoW
    body_text: '<div style="font-family:''Google Sans'',Roboto,Arial,sans-serif;font-size:13px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#3c4043;padding:4px 8px;overflow:hidden;white-space:nowrap;"><img src="https://usercentrics.com/wp-content/uploads/2020/04/Dept.svg?v=efb74c10d9daf4c6" style="height: 24px; vertical-align: middle; margin-right: 8px;" />Search Operations</div>'
    row: 0
    col: 0
    width: 4
    height: 2

  - name: nav_wow_1
    type: button
    tab_name: WoW
    rich_content_json: '{"text": "Performance","description": "Performance","href": "/dashboards/sekisuihouse_pacing::search_performance","newTab": false,"alignment": "left","size": "medium","style": "OUTLINED","color": "#3C4043"}'
    row: 2
    col: 0
    width: 4
    height: 1

  - name: nav_wow_2
    type: button
    tab_name: WoW
    rich_content_json: '{"text": "Pacing","description": "Pacing","href": "","targetTabName": "Pacing","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 3
    col: 0
    width: 4
    height: 1

  - name: nav_wow_4
    type: button
    tab_name: WoW
    rich_content_json: '{"text": "Dump Tables","description": "Dump Tables","href": "","targetTabName": "Dump","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 4
    col: 0
    width: 4
    height: 1

  - name: nav_wow_5
    type: button
    tab_name: WoW
    rich_content_json: '{"text": "WoW Overview","description": "WoW Overview","href": "","targetTabName": "WoW","newTab": false,"alignment": "left","size": "medium","style": "FILLED","color": "#1A73E8"}'
    row: 5
    col: 0
    width: 4
    height: 1

  - name: nav_wow_6
    type: button
    tab_name: WoW
    rich_content_json: '{"text": "Campaign & Budget","description": "Campaign & Budget","href": "","targetTabName": "Docs","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 6
    col: 0
    width: 4
    height: 1

  - name: Segment 1
    type: filter
    tab_name: WoW
    row: 0
    col: 4
    width: 5
    height: 1
    ui_config:
      type: dropdown_menu
      display: overflow

  - name: Segment 2
    type: filter
    tab_name: WoW
    row: 0
    col: 9
    width: 5
    height: 1
    ui_config:
      type: dropdown_menu
      display: overflow

  - name: Segment 3
    type: filter
    tab_name: WoW
    row: 0
    col: 14
    width: 5
    height: 1
    ui_config:
      type: dropdown_menu
      display: overflow

  - name: Campaign
    type: filter
    tab_name: WoW
    row: 0
    col: 19
    width: 5
    height: 1
    ui_config:
      type: dropdown_menu
      display: overflow

  - name: wow_overview
    title: "WoW Overview"
    tab_name: WoW
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    type: looker_grid
    fields: [sekisuihouse_pacing_looker_dtable.publisher, sekisuihouse_pacing_looker_dtable.week_start_date,
      sekisuihouse_pacing_looker_dtable.week_end_date, sekisuihouse_pacing_looker_dtable.total_cost,
      sekisuihouse_pacing_looker_dtable.total_clicks, sekisuihouse_pacing_looker_dtable.total_impressions,
      sekisuihouse_pacing_looker_dtable.cpc, sekisuihouse_pacing_looker_dtable.ctr,
      sekisuihouse_pacing_looker_dtable.total_conversions_measure, sekisuihouse_pacing_looker_dtable.conversion_rate,
      sekisuihouse_pacing_looker_dtable.roas]
    sorts: [sekisuihouse_pacing_looker_dtable.week_start_date desc]
    limit: 500
    show_view_names: false
    show_row_numbers: false
    show_totals: true
    show_row_totals: false
    table_theme: white
    header_font_size: 12
    rows_font_size: 12
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Date Range: sekisuihouse_pacing_looker_dtable.date_date
      Segment 1: sekisuihouse_pacing_looker_dtable.segment_1
      Segment 2: sekisuihouse_pacing_looker_dtable.segment_2
      Segment 3: sekisuihouse_pacing_looker_dtable.segment_3
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
    row: 1
    col: 4
    width: 20
    height: 8

  - name: wow_deltas
    title: "WoW Overview — % change vs previous week"
    tab_name: WoW
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    type: looker_grid
    fields: [sekisuihouse_pacing_looker_dtable.iso_week_label, sekisuihouse_pacing_looker_dtable.week_start_date,
      sekisuihouse_pacing_looker_dtable.week_end_date, sekisuihouse_pacing_looker_dtable.total_cost,
      sekisuihouse_pacing_looker_dtable.total_clicks, sekisuihouse_pacing_looker_dtable.total_impressions,
      sekisuihouse_pacing_looker_dtable.cpc, sekisuihouse_pacing_looker_dtable.ctr,
      sekisuihouse_pacing_looker_dtable.total_conversions_measure]
    dynamic_fields:
    - table_calculation: pct_spend
      label: "% Δ Spend"
      expression: "(${sekisuihouse_pacing_looker_dtable.total_cost} - offset(${sekisuihouse_pacing_looker_dtable.total_cost},\
        \ 1)) / offset(${sekisuihouse_pacing_looker_dtable.total_cost}, 1)"
      value_format_name: percent_2
      _kind_hint: measure
      _type_hint: number
    - table_calculation: pct_clicks
      label: "% Δ Clicks"
      expression: "(${sekisuihouse_pacing_looker_dtable.total_clicks} - offset(${sekisuihouse_pacing_looker_dtable.total_clicks},\
        \ 1)) / offset(${sekisuihouse_pacing_looker_dtable.total_clicks}, 1)"
      value_format_name: percent_2
      _kind_hint: measure
      _type_hint: number
    - table_calculation: pct_impressions
      label: "% Δ Impressions"
      expression: "(${sekisuihouse_pacing_looker_dtable.total_impressions} - offset(${sekisuihouse_pacing_looker_dtable.total_impressions},\
        \ 1)) / offset(${sekisuihouse_pacing_looker_dtable.total_impressions}, 1)"
      value_format_name: percent_2
      _kind_hint: measure
      _type_hint: number
    - table_calculation: pct_cpc
      label: "% Δ CPC"
      expression: "(${sekisuihouse_pacing_looker_dtable.cpc} - offset(${sekisuihouse_pacing_looker_dtable.cpc},\
        \ 1)) / offset(${sekisuihouse_pacing_looker_dtable.cpc}, 1)"
      value_format_name: percent_2
      _kind_hint: measure
      _type_hint: number
    - table_calculation: pct_ctr
      label: "% Δ CTR"
      expression: "(${sekisuihouse_pacing_looker_dtable.ctr} - offset(${sekisuihouse_pacing_looker_dtable.ctr},\
        \ 1)) / offset(${sekisuihouse_pacing_looker_dtable.ctr}, 1)"
      value_format_name: percent_2
      _kind_hint: measure
      _type_hint: number
    - table_calculation: pct_conversions
      label: "% Δ Conversions"
      expression: "(${sekisuihouse_pacing_looker_dtable.total_conversions_measure} - offset(${sekisuihouse_pacing_looker_dtable.total_conversions_measure},\
        \ 1)) / offset(${sekisuihouse_pacing_looker_dtable.total_conversions_measure}, 1)"
      value_format_name: percent_2
      _kind_hint: measure
      _type_hint: number
    sorts: [sekisuihouse_pacing_looker_dtable.week_start_date desc]
    limit: 100
    show_view_names: false
    show_row_numbers: false
    show_totals: false
    show_row_totals: false
    table_theme: white
    header_font_size: 12
    rows_font_size: 12
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Date Range: sekisuihouse_pacing_looker_dtable.date_date
      Segment 1: sekisuihouse_pacing_looker_dtable.segment_1
      Segment 2: sekisuihouse_pacing_looker_dtable.segment_2
      Segment 3: sekisuihouse_pacing_looker_dtable.segment_3
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
    row: 9
    col: 0
    width: 24
    height: 10

  - name: wow_by_segment
    title: "WoW Overview by Segment"
    tab_name: WoW
    type: looker_grid
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    fields: [sekisuihouse_pacing_looker_dtable.breakdown_1, sekisuihouse_pacing_looker_dtable.iso_week_label,
      sekisuihouse_pacing_looker_dtable.week_start_date, sekisuihouse_pacing_looker_dtable.week_end_date,
      sekisuihouse_pacing_looker_dtable.total_cost, sekisuihouse_pacing_looker_dtable.total_clicks,
      sekisuihouse_pacing_looker_dtable.total_impressions, sekisuihouse_pacing_looker_dtable.cpc,
      sekisuihouse_pacing_looker_dtable.ctr, sekisuihouse_pacing_looker_dtable.total_conversions_measure,
      sekisuihouse_pacing_looker_dtable.conversion_rate, sekisuihouse_pacing_looker_dtable.cpa,
      sekisuihouse_pacing_looker_dtable.roas]
    sorts: [sekisuihouse_pacing_looker_dtable.breakdown_1, sekisuihouse_pacing_looker_dtable.week_start_date desc]
    limit: 500
    show_view_names: false
    show_row_numbers: false
    show_totals: true
    show_row_totals: false
    table_theme: white
    header_font_size: 12
    rows_font_size: 12
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Date Range: sekisuihouse_pacing_looker_dtable.date_date
      Segment 1: sekisuihouse_pacing_looker_dtable.segment_1
      Segment 2: sekisuihouse_pacing_looker_dtable.segment_2
      Segment 3: sekisuihouse_pacing_looker_dtable.segment_3
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
      Breakdown 1: sekisuihouse_pacing_looker_dtable.breakdown_1_selector
    row: 19
    col: 0
    width: 24
    height: 12

  # ------------------------------------------------------------------- TAB: Docs
  - name: nav_docs_0
    type: text
    tab_name: Docs
    body_text: '<div style="font-family:''Google Sans'',Roboto,Arial,sans-serif;font-size:13px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#3c4043;padding:4px 8px;overflow:hidden;white-space:nowrap;"><img src="https://usercentrics.com/wp-content/uploads/2020/04/Dept.svg?v=efb74c10d9daf4c6" style="height: 24px; vertical-align: middle; margin-right: 8px;" />Search Operations</div>'
    row: 0
    col: 0
    width: 4
    height: 2

  - name: nav_docs_1
    type: button
    tab_name: Docs
    rich_content_json: '{"text": "Performance","description": "Performance","href": "/dashboards/sekisuihouse_pacing::search_performance","newTab": false,"alignment": "left","size": "medium","style": "OUTLINED","color": "#3C4043"}'
    row: 2
    col: 0
    width: 4
    height: 1

  - name: nav_docs_2
    type: button
    tab_name: Docs
    rich_content_json: '{"text": "Pacing","description": "Pacing","href": "","targetTabName": "Pacing","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 3
    col: 0
    width: 4
    height: 1

  - name: nav_docs_4
    type: button
    tab_name: Docs
    rich_content_json: '{"text": "Dump Tables","description": "Dump Tables","href": "","targetTabName": "Dump","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 4
    col: 0
    width: 4
    height: 1

  - name: nav_docs_5
    type: button
    tab_name: Docs
    rich_content_json: '{"text": "WoW Overview","description": "WoW Overview","href": "","targetTabName": "WoW","newTab": false,"alignment": "left","size": "medium","style": "TRANSPARENT","color": "#3C4043"}'
    row: 5
    col: 0
    width: 4
    height: 1

  - name: nav_docs_6
    type: button
    tab_name: Docs
    rich_content_json: '{"text": "Campaign & Budget","description": "Campaign & Budget","href": "","targetTabName": "Docs","newTab": false,"alignment": "left","size": "medium","style": "FILLED","color": "#1A73E8"}'
    row: 6
    col: 0
    width: 4
    height: 1

  - name: docs_campaign_dimensions
    title: "Campaign Dimensions Doc"
    tab_name: Docs
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    type: looker_grid
    fields: [sekisuihouse_pacing_looker_dtable.account, sekisuihouse_pacing_looker_dtable.campaign,
      sekisuihouse_pacing_looker_dtable.segment_1, sekisuihouse_pacing_looker_dtable.segment_2,
      sekisuihouse_pacing_looker_dtable.segment_3, sekisuihouse_pacing_looker_dtable.budget_line_item,
      sekisuihouse_pacing_looker_dtable.total_budget]
    sorts: [sekisuihouse_pacing_looker_dtable.account, sekisuihouse_pacing_looker_dtable.campaign]
    limit: 500
    show_view_names: false
    show_row_numbers: false
    show_totals: false
    show_row_totals: false
    table_theme: white
    header_font_size: 12
    rows_font_size: 12
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Date Range: sekisuihouse_pacing_looker_dtable.date_date
      Segment 1: sekisuihouse_pacing_looker_dtable.segment_1
      Segment 2: sekisuihouse_pacing_looker_dtable.segment_2
      Segment 3: sekisuihouse_pacing_looker_dtable.segment_3
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
      Budget Line Item: sekisuihouse_pacing_looker_dtable.budget_line_item
    row: 0
    col: 4
    width: 20
    height: 8

  - name: docs_budget_line_item
    title: "Budget Line Item Doc"
    tab_name: Docs
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    type: looker_grid
    fields: [sekisuihouse_pacing_looker_dtable.date_year, sekisuihouse_pacing_looker_dtable.total_budget,
      sekisuihouse_pacing_looker_dtable.total_cost, sekisuihouse_pacing_looker_dtable.budget_utilization]
    sorts: [sekisuihouse_pacing_looker_dtable.date_year desc]
    limit: 100
    show_view_names: false
    show_row_numbers: false
    show_totals: true
    show_row_totals: false
    table_theme: white
    header_font_size: 12
    rows_font_size: 12
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
      Budget Line Item: sekisuihouse_pacing_looker_dtable.budget_line_item
    row: 8
    col: 0
    width: 24
    height: 7

  - name: dumptable2_wow_performance
    title: "WoW Performance"
    tab_name: Dump
    type: looker_grid
    model: sekisuihouse_pacing
    explore: sekisuihouse_pacing_looker_dtable
    fields: [sekisuihouse_pacing_looker_dtable.publisher, sekisuihouse_pacing_looker_dtable.week_start_date,
      sekisuihouse_pacing_looker_dtable.week_end_date, sekisuihouse_pacing_looker_dtable.total_cost,
      sekisuihouse_pacing_looker_dtable.total_clicks, sekisuihouse_pacing_looker_dtable.total_impressions,
      sekisuihouse_pacing_looker_dtable.cpc, sekisuihouse_pacing_looker_dtable.ctr,
      sekisuihouse_pacing_looker_dtable.total_conversions_measure, sekisuihouse_pacing_looker_dtable.conversion_rate,
      sekisuihouse_pacing_looker_dtable.cpa, sekisuihouse_pacing_looker_dtable.roas]
    sorts: [sekisuihouse_pacing_looker_dtable.week_start_date desc]
    limit: 500
    show_view_names: false
    show_row_numbers: false
    show_totals: true
    show_row_totals: false
    table_theme: white
    header_font_size: 12
    rows_font_size: 12
    listen:
      Account: sekisuihouse_pacing_looker_dtable.account
      Date Range: sekisuihouse_pacing_looker_dtable.date_date
      Segment 1: sekisuihouse_pacing_looker_dtable.segment_1
      Segment 2: sekisuihouse_pacing_looker_dtable.segment_2
      Segment 3: sekisuihouse_pacing_looker_dtable.segment_3
      Campaign: sekisuihouse_pacing_looker_dtable.campaign
    row: 20
    col: 0
    width: 24
    height: 10
