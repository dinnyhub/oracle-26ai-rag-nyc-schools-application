prompt --application/shared_components/ai_config/learn_more_ai
begin
--   Manifest
--     AI CONFIG: Learn More AI
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.15'
,p_default_workspace_id=>235550774851678915
,p_default_application_id=>950
,p_default_id_offset=>0
,p_default_owner=>'DINESHP2001297GMAILCOM'
);
wwv_flow_imp_shared.create_ai_config(
 p_id=>wwv_flow_imp.id(238798879389585393)
,p_name=>'Learn More AI'
,p_static_id=>'learn_more_ai'
,p_system_prompt=>'If the question cannot be answered based on the above context, say "Information Not Found!".'
,p_welcome_message=>'Welcome! How may I help you?'
,p_version_scn=>47066984443426
);
wwv_flow_imp_shared.create_ai_config_rag_source(
 p_id=>wwv_flow_imp.id(238819528499596419)
,p_name=>'School Context'
,p_rag_type=>'DATA_SOURCE'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select title',
'    from table( apex_search.search(',
'               p_search_static_ids => apex_t_varchar2( ''highschool_info''),',
'               p_search_expression => :APEX$AI_LAST_USER_PROMPT ) );'))
);
wwv_flow_imp.component_end;
end;
/
