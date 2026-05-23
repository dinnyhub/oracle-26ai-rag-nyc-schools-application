prompt --workspace/remote_servers/db_onnx_model
begin
--   Manifest
--     REMOTE SERVER: DB ONNX Model
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.15'
,p_default_workspace_id=>235550774851678915
,p_default_application_id=>950
,p_default_id_offset=>0
,p_default_owner=>'DINESHP2001297GMAILCOM'
);
wwv_imp_workspace.create_remote_server(
 p_id=>wwv_flow_imp.id(238990801831356117)
,p_name=>'DB ONNX Model'
,p_static_id=>'db_onnx_model'
,p_base_url=>nvl(wwv_flow_application_install.get_remote_server_base_url('db_onnx_model'),'https://localhost')
,p_https_host=>nvl(wwv_flow_application_install.get_remote_server_https_host('db_onnx_model'),'')
,p_server_type=>'VECTOR'
,p_ords_timezone=>nvl(wwv_flow_application_install.get_remote_server_ords_tz('db_onnx_model'),'')
,p_remote_sql_default_schema=>nvl(wwv_flow_application_install.get_remote_server_default_db('db_onnx_model'),'')
,p_mysql_sql_modes=>nvl(wwv_flow_application_install.get_remote_server_sql_mode('db_onnx_model'),'')
,p_prompt_on_install=>false
,p_ai_is_builder_service=>false
,p_ai_model_name=>nvl(wwv_flow_application_install.get_remote_server_ai_model('db_onnx_model'),'')
,p_ai_http_headers=>nvl(wwv_flow_application_install.get_remote_server_ai_headers('db_onnx_model'),'')
,p_ai_attributes=>nvl(wwv_flow_application_install.get_remote_server_ai_attrs('db_onnx_model'),'')
,p_embedding_type=>'ONNX'
,p_emb_local_model_owner=>'DINESHP2001297GMAILCOM'
,p_emb_local_model_name=>'DOC_MODEL'
);
wwv_flow_imp.component_end;
end;
/
