// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed application billing details definition.
class const ApplicationBillingDetailsDefinitionResponse({
  /// The managed application resource usage Id.
  final pulumi.Input<String?>? resourceUsageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceUsageId': ?resourceUsageId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUsageId: pulumi.decodeOptionalInput(
        map['resourceUsageId'],
        pulumi.decodeString,
      ),
    );
  }
}
