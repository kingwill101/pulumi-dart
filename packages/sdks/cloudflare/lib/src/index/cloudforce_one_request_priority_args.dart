// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_cloudforce_one_request_priority_cloudforce_one_request_priority_args_doc}
/// The set of arguments for CloudforceOneRequestPriority.
/// {@endtemplate}
/// {@macro pulumi_index_cloudforce_one_request_priority_cloudforce_one_request_priority_args_doc}
class const CloudforceOneRequestPriorityArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// List of labels.
  required final pulumi.Input<List<String>> labels,

  /// Priority.
  required final pulumi.Input<int> priority,

  /// Requirement.
  required final pulumi.Input<String> requirement,

  /// The CISA defined Traffic Light Protocol (TLP).
  /// Available values: "clear", "amber", "amber-strict", "green", "red".
  required final pulumi.Input<String> tlp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'labels': labels,
      'priority': priority,
      'requirement': requirement,
      'tlp': tlp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      requirement: pulumi.decodeInput(map['requirement'], pulumi.decodeString),
      tlp: pulumi.decodeInput(map['tlp'], pulumi.decodeString),
    );
  }
}
