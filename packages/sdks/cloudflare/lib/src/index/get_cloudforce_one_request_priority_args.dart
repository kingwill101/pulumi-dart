// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_cloudforce_one_request_priority_get_cloudforce_one_request_priority_args_doc}
/// Arguments for getCloudforceOneRequestPriority.
/// {@endtemplate}
/// {@macro pulumi_index_get_cloudforce_one_request_priority_get_cloudforce_one_request_priority_args_doc}
class const GetCloudforceOneRequestPriorityArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// UUID.
  required final pulumi.Input<String> priorityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'priorityId': priorityId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      priorityId: pulumi.decodeInput(map['priorityId'], pulumi.decodeString),
    );
  }
}
