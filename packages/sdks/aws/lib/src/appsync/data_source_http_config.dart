// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_http_config_authorization_config.dart';

class const DataSourceHttpConfig({
  /// Authorization configuration in case the HTTP endpoint requires authorization. See `authorizationConfig` Block for details.
  final pulumi.Input<DataSourceHttpConfigAuthorizationConfig?>?
  authorizationConfig,

  /// HTTP URL.
  required final pulumi.Input<String> endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceHttpConfigAuthorizationConfig,
            Map<String, dynamic>
          >(authorizationConfig, (value) => value.toMap()),
      'endpoint': endpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationConfig: pulumi.decodeOptionalObjectInput(
        map['authorizationConfig'],
        DataSourceHttpConfigAuthorizationConfig.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
    );
  }
}
