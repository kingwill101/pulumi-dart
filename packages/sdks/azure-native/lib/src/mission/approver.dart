// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Approver Metadata for approvals request.
class const Approver({
  /// Action Performed by approver
  final pulumi.Input<dynamic>? actionPerformed,

  /// Entra ObjectID of the approver
  required final pulumi.Input<String> approverEntraId,

  /// approval request last updated at
  required final pulumi.Input<String> lastUpdatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionPerformed': ?actionPerformed,
      'approverEntraId': approverEntraId,
      'lastUpdatedAt': lastUpdatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionPerformed: pulumi.decodeOptionalInput(
        map['actionPerformed'],
        (value) => value,
      ),
      approverEntraId: pulumi.decodeInput(
        map['approverEntraId'],
        pulumi.decodeString,
      ),
      lastUpdatedAt: pulumi.decodeInput(
        map['lastUpdatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
