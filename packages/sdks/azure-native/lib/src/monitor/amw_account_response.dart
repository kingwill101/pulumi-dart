// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an Azure Monitor Workspace (AMW) account used for emitting metrics.
class const AmwAccountResponse({
  /// The ARM resource ID of the managed identity with access to the source account.
  required final pulumi.Input<String> identity,

  /// The ARM resource ID of the account where metrics are emitted.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identity': identity, 'resourceId': resourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
