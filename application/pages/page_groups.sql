prompt --application/pages/page_groups
begin
--   Manifest
--     PAGE GROUPS: 950
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.15'
,p_default_workspace_id=>235550774851678915
,p_default_application_id=>950
,p_default_id_offset=>0
,p_default_owner=>'DINESHP2001297GMAILCOM'
);
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(238642198528484531)
,p_group_name=>'Administration'
);
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(238660101071484594)
,p_group_name=>'User Settings'
);
wwv_flow_imp.component_end;
end;
/
