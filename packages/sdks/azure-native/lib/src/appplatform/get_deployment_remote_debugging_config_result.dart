// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDeploymentRemoteDebuggingConfig.
class const GetDeploymentRemoteDebuggingConfigResult({
  /// Indicate if remote debugging is enabled
  final bool? enabled,

  /// Application debugging port
  final int? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
    );
  }
}
