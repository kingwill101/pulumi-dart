// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionExportsReconciliationWarning({
  /// The class name the warning is about.
  final pulumi.Input<String?>? class_,

  /// Human-readable explanation of the warning.
  final pulumi.Input<String?>? message,

  /// The provisioned namespace the warning relates to, when applicable.
  final pulumi.Input<String?>? namespaceId,

  /// Stable, machine-readable tag identifying which reconciliation scenario produced an error, warning, or info entry. Clients may branch on this value instead of parsing `message`.
  final pulumi.Input<String?>? scenario,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'class': ?class_,
      'message': ?message,
      'namespaceId': ?namespaceId,
      'scenario': ?scenario,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      class_: pulumi.decodeOptionalInput(map['class'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      scenario: pulumi.decodeOptionalInput(
        map['scenario'],
        pulumi.decodeString,
      ),
    );
  }
}
