// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionExportsReconciliationInfo({
  /// The class name the info entry is about.
  final pulumi.Input<String?>? class_,

  /// Human-readable explanation.
  final pulumi.Input<String?>? message,

  /// The provisioned namespace the entry relates to, when applicable.
  final pulumi.Input<String?>? namespaceId,

  /// Other Workers in the account that still bind to the affected class. Advisory: while non-empty the tombstone is not yet safe to remove — redeploy these Workers with bindings re-pointed first.
  final pulumi.Input<List<String>?>? referencingScripts,

  /// Stable, machine-readable tag identifying which reconciliation scenario produced an error, warning, or info entry. Clients may branch on this value instead of parsing `message`.
  final pulumi.Input<String?>? scenario,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'class': ?class_,
      'message': ?message,
      'namespaceId': ?namespaceId,
      'referencingScripts': ?referencingScripts,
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
      referencingScripts: pulumi.decodeOptionalInput(
        map['referencingScripts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scenario: pulumi.decodeOptionalInput(
        map['scenario'],
        pulumi.decodeString,
      ),
    );
  }
}
