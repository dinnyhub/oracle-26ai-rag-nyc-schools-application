prompt --workspace/remote_servers/oci_genai
begin
--   Manifest
--     REMOTE SERVER: OCI GenAI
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
 p_id=>wwv_flow_imp.id(235552019894678928)
,p_name=>'OCI GenAI'
,p_static_id=>'oci_gen_ai'
,p_base_url=>nvl(wwv_flow_application_install.get_remote_server_base_url('oci_gen_ai'),'https://inference.generativeai.us-chicago-1.oci.oraclecloud.com')
,p_https_host=>nvl(wwv_flow_application_install.get_remote_server_https_host('oci_gen_ai'),'')
,p_server_type=>'GENERATIVE_AI'
,p_ords_timezone=>nvl(wwv_flow_application_install.get_remote_server_ords_tz('oci_gen_ai'),'')
,p_credential_id=>wwv_flow_imp.id(235551755599678927)
,p_remote_sql_default_schema=>nvl(wwv_flow_application_install.get_remote_server_default_db('oci_gen_ai'),'')
,p_mysql_sql_modes=>nvl(wwv_flow_application_install.get_remote_server_sql_mode('oci_gen_ai'),'')
,p_prompt_on_install=>false
,p_ai_provider_type=>'OCI_GENAI'
,p_ai_is_builder_service=>true
,p_ai_model_name=>nvl(wwv_flow_application_install.get_remote_server_ai_model('oci_gen_ai'),'meta.llama-3.3-70b-instruct')
,p_ai_http_headers=>nvl(wwv_flow_application_install.get_remote_server_ai_headers('oci_gen_ai'),'')
,p_ai_attributes=>nvl(wwv_flow_application_install.get_remote_server_ai_attrs('oci_gen_ai'),'{"compartmentId":"ocid1.compartment.oc1..aaaaaaaal6p4vtvg6ykzv426wxb4cwvgfrw6ztfpti2elpkali6wj3v23yla","servingMode":{"modelId":"meta.llama-3.3-70b-instruct","servingType":"ON_DEMAND"}}')
);
wwv_flow_imp.component_end;
end;
/
