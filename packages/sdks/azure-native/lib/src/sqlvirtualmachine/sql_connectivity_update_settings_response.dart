// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set the access level and network port settings for SQL Server.
class const SqlConnectivityUpdateSettingsResponse({
  /// SQL Server connectivity option.
  final pulumi.Input<String?>? connectivityType,

  /// SQL Server port.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectivityType': ?connectivityType,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectivityType: pulumi.decodeOptionalInput(
        map['connectivityType'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
