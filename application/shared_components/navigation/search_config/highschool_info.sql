prompt --application/shared_components/navigation/search_config/highschool_info
begin
--   Manifest
--     SEARCH CONFIG: Highschool Info
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.15'
,p_default_workspace_id=>235550774851678915
,p_default_application_id=>950
,p_default_id_offset=>0
,p_default_owner=>'DINESHP2001297GMAILCOM'
);
wwv_flow_imp_shared.create_search_config(
 p_id=>wwv_flow_imp.id(238995351002378668)
,p_label=>'Highschool Info'
,p_static_id=>'highschool_info'
,p_search_type=>'VECTOR'
,p_location=>'LOCAL'
,p_query_type=>'TABLE'
,p_query_table=>'HIGH_SCHOOL_INFO'
,p_query_where=>'SCHOOL_ID = :P2_SCHOOL_ID'
,p_oratext_index_column_name=>'CHUNK_V'
,p_vector_provider_id =>wwv_flow_imp.id(238990801831356117)
,p_vector_search_type=>'EXACT'
,p_vector_distance_metric=>'COSINE'
,p_return_max_results=>1
,p_pk_column_name=>'ID'
,p_title_column_name=>'CHUNK_C'
,p_icon_source_type=>'INITIALS'
,p_version_scn=>47066982408155
);
wwv_flow_imp.component_end;
end;
/
