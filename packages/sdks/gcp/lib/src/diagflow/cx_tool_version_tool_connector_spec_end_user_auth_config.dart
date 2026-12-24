// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_tool_version_tool_connector_spec_end_user_auth_config_oauth2_auth_code_config.dart';
import 'cx_tool_version_tool_connector_spec_end_user_auth_config_oauth2_jwt_bearer_config.dart';

class const CxToolVersionToolConnectorSpecEndUserAuthConfig({
  /// Oauth 2.0 Authorization Code authentication. This field is part of a union field `endUserAuthConfig`. Only one of `oauth2AuthCodeConfig` or `oauth2JwtBearerConfig` may be set.
  /// Structure is documented below.
  final pulumi.Input<
    CxToolVersionToolConnectorSpecEndUserAuthConfigOauth2AuthCodeConfig?
  >?
  oauth2AuthCodeConfig,

  /// JWT Profile Oauth 2.0 Authorization Grant authentication.. This field is part of a union field `endUserAuthConfig`. Only one of `oauth2AuthCodeConfig` or `oauth2JwtBearerConfig` may be set.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedToolConnectorSpecEndUserAuthConfigOauth2AuthCodeConfig"&gt;&lt;/a&gt;The `oauth2AuthCodeConfig` block supports:
  final pulumi.Input<
    CxToolVersionToolConnectorSpecEndUserAuthConfigOauth2JwtBearerConfig?
  >?
  oauth2JwtBearerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauth2AuthCodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolVersionToolConnectorSpecEndUserAuthConfigOauth2AuthCodeConfig,
            Map<String, dynamic>
          >(oauth2AuthCodeConfig, (value) => value.toMap()),
      'oauth2JwtBearerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolVersionToolConnectorSpecEndUserAuthConfigOauth2JwtBearerConfig,
            Map<String, dynamic>
          >(oauth2JwtBearerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauth2AuthCodeConfig: pulumi.decodeOptionalObjectInput(
        map['oauth2AuthCodeConfig'],
        CxToolVersionToolConnectorSpecEndUserAuthConfigOauth2AuthCodeConfig
            .fromMap,
      ),
      oauth2JwtBearerConfig: pulumi.decodeOptionalObjectInput(
        map['oauth2JwtBearerConfig'],
        CxToolVersionToolConnectorSpecEndUserAuthConfigOauth2JwtBearerConfig
            .fromMap,
      ),
    );
  }
}
