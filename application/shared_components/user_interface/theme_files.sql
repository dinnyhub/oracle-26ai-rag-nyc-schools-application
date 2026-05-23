prompt --application/shared_components/user_interface/theme_files
begin
--   Manifest
--     THEME FILES: 950
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.15'
,p_default_workspace_id=>235550774851678915
,p_default_application_id=>950
,p_default_id_offset=>0
,p_default_owner=>'DINESHP2001297GMAILCOM'
);
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '2F2A210D0A20436F707972696768742028632920323032302C20323032342C204F7261636C6520616E642F6F722069747320616666696C69617465732E0D0A202A2F0D0A0D0A2E612D46532D626F6479496E6E6572202E617065782D6974656D2D636865';
wwv_flow_imp.g_varchar2_table(2) := '636B626F78207B0D0A202020206D61782D6865696768743A2033323070783B0D0A202020206F766572666C6F773A206175746F3B0D0A7D0D0A0D0A2E6E6F2D6974656D2D7569207B0D0A202020202D2D612D6669656C642D696E7075742D626F72646572';
wwv_flow_imp.g_varchar2_table(3) := '2D77696474683A203070783B0D0A202020202D2D612D6669656C642D696E7075742D6261636B67726F756E642D636F6C6F723A207472616E73706172656E743B0D0A7D';
wwv_flow_imp_shared.create_theme_file(
 p_id=>wwv_flow_imp.id(238762657268554801)
,p_theme_id=>42
,p_file_name=>'238762261521554798.css'
,p_mime_type=>'text/css'
,p_file_charset=>'utf-8'
,p_file_content => wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
wwv_flow_imp.component_end;
end;
/
