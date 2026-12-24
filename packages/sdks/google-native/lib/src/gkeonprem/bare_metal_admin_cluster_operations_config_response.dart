// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BareMetalAdminClusterOperationsConfig specifies the admin cluster's observability infrastructure.
class const BareMetalAdminClusterOperationsConfigResponse({
  /// Whether collection of application logs/metrics should be enabled (in addition to system logs/metrics).
  required final pulumi.Input<bool> enableApplicationLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableApplicationLogs': enableApplicationLogs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableApplicationLogs: pulumi.decodeInput(
        map['enableApplicationLogs'],
        pulumi.decodeBool,
      ),
    );
  }
}
