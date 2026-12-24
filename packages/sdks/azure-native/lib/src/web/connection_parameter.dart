// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_oauth_settings.dart';
import 'connection_parameter_type.dart';

/// Connection provider parameters
class const ConnectionParameter({
  /// OAuth settings for the connection provider
  final pulumi.Input<ApiOAuthSettings?>? oAuthSettings,

  /// Type of the parameter
  final pulumi.Input<ConnectionParameterType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oAuthSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ApiOAuthSettings,
            Map<String, dynamic>
          >(oAuthSettings, (value) => value.toMap()),
      'type':
          ?pulumi.Input.mapOptionalInputValue<ConnectionParameterType, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oAuthSettings: pulumi.decodeOptionalObjectInput(
        map['oAuthSettings'],
        ApiOAuthSettings.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ConnectionParameterType.fromValue,
      ),
    );
  }
}
