// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning status of Inbound Rule
class const InboundRuleStatusProvisioningStatusResponse({
  /// The ID of the operation performed on the inbound rule
  final pulumi.Input<String?>? operationId,

  /// The status of the operation performed on the inbound rule [Succeeded, Failed, InProgress]
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operationId': ?operationId, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
