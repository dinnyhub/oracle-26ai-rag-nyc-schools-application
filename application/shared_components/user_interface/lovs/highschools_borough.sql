prompt --application/shared_components/user_interface/lovs/highschools_borough
begin
--   Manifest
--     HIGHSCHOOLS.BOROUGH
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.15'
,p_default_workspace_id=>235550774851678915
,p_default_application_id=>950
,p_default_id_offset=>0
,p_default_owner=>'DINESHP2001297GMAILCOM'
);
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(238883007810689845)
,p_lov_name=>'HIGHSCHOOLS.BOROUGH'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'HIGHSCHOOLS'
,p_return_column_name=>'ID'
,p_display_column_name=>'BOROUGH'
,p_default_sort_column_name=>'BOROUGH'
,p_default_sort_direction=>'ASC'
,p_version_scn=>47066272592484
);
wwv_flow_imp.component_end;
end;
/
