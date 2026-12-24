// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_oauth_settings_response.dart';

/// Connection provider parameters
class const ConnectionParameterResponse({
  /// OAuth settings for the connection provider
  final pulumi.Input<ApiOAuthSettingsResponse?>? oAuthSettings,

  /// Type of the parameter
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oAuthSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ApiOAuthSettingsResponse,
            Map<String, dynamic>
          >(oAuthSettings, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oAuthSettings: pulumi.decodeOptionalObjectInput(
        map['oAuthSettings'],
        ApiOAuthSettingsResponse.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
