// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkVirtualApplianceBootDiagnosticLogs.
class const GetNetworkVirtualApplianceBootDiagnosticLogsResult({
  /// The network virtual appliance instance id for which boot diagnostic logs is being requested
  final int? instanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceId': ?instanceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeInt),
    );
  }
}
