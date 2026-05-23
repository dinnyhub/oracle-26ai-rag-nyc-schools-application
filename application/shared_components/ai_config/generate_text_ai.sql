prompt --application/shared_components/ai_config/generate_text_ai
begin
--   Manifest
--     AI CONFIG: Generate Text AI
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
 p_id=>wwv_flow_imp.id(238914391423748330)
,p_name=>'Generate Text AI'
,p_static_id=>'generate_text_ai'
,p_remote_server_id=>wwv_flow_imp.id(235552019894678928)
,p_system_prompt=>wwv_flow_string.join(wwv_flow_t_varchar2(
'As a parent of a kid who is seeking admission to a school, write an E-mail applying to a school.',
'Use the info provided.'))
,p_version_scn=>47066351355646
);
wwv_flow_imp_shared.create_ai_config_rag_source(
 p_id=>wwv_flow_imp.id(238926820237774336)
,p_name=>'Details to Generate Email Text'
,p_description=>'The RAG source query will fetch the relevent details about a particular school. These details are then used to generate an email text for applying to a school'
,p_rag_type=>'FUNCTION_BODY'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'L_SCHOOL_NAME HIGHSCHOOLS.SCHOOL_NAME%TYPE;',
'L_PROMPT CLOB;',
'BEGIN',
'    SELECT SCHOOL_NAME INTO L_SCHOOL_NAME ',
'    FROM HIGHSCHOOLS WHERE ID = :P3_SCHOOL_ID;',
'    L_PROMPT :=',
'        q''[',
'        Parent Name : ]''|| :P3_PARENT_NAME||chr(10)||chr(13) ||q''[',
'        Applicant Name : ]''|| :P3_STUDENT_NAME||chr(10)||chr(13) ||q''[',
'        School Name : ]''|| initcap(L_SCHOOL_NAME)||chr(10)||chr(13);',
'',
'    return L_PROMPT;',
'',
'END;'))
,p_function_body_language=>'PLSQL'
);
wwv_flow_imp.component_end;
end;
/
