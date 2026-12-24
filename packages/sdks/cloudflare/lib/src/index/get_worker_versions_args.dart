// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_worker_versions_get_worker_versions_args_doc}
/// Arguments for getWorkerVersions.
/// {@endtemplate}
/// {@macro pulumi_index_get_worker_versions_get_worker_versions_args_doc}
class const GetWorkerVersionsArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Identifier for the Worker, which can be ID or name.
  required final pulumi.Input<String> workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'workerId': workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
    );
  }
}
