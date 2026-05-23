prompt --application/shared_components/user_interface/theme_style
begin
--   Manifest
--     THEME STYLE: 950
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.15'
,p_default_workspace_id=>235550774851678915
,p_default_application_id=>950
,p_default_id_offset=>0
,p_default_owner=>'DINESHP2001297GMAILCOM'
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(238762261521554798)
,p_theme_id=>42
,p_name=>'Redwood Light Custom'
,p_css_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/oracle-fonts/oraclesans-apex#MIN#.css?v=#APEX_VERSION#',
'#THEME_FILES#css/Redwood#MIN#.css?v=#APEX_VERSION#'))
,p_css_classes=>' rw-pillar--rose rw-mode-header--dark rw-mode-nav--dark rw-mode-body-header--dark'
,p_is_public=>true
,p_is_accessible=>false
,p_theme_roller_input_file_urls=>'#THEME_FILES#less/theme/Redwood-Theme.less'
,p_theme_roller_config=>'{"classes":["rw-pillar--rose","rw-mode-header--dark","rw-mode-nav--dark","rw-mode-body-header--dark"],"vars":{},"customCSS":".a-FS-bodyInner .apex-item-checkbox {\n    max-height: 320px;\n    overflow: auto;\n}\n\n.no-item-ui {\n    --a-field-input-b'
||'order-width: 0px;\n    --a-field-input-background-color: transparent;\n}","useCustomLess":"N"}'
,p_theme_roller_output_file_url=>'#THEME_DB_FILES#238762261521554798.css'
,p_theme_roller_read_only=>false
);
wwv_flow_imp.component_end;
end;
/
