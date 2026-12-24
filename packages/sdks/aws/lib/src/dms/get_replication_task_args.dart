// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dms_get_replication_task_get_replication_task_args_doc}
/// Arguments for getReplicationTask.
/// {@endtemplate}
/// {@macro pulumi_dms_get_replication_task_get_replication_task_args_doc}
class const GetReplicationTaskArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The replication task identifier.
  required final pulumi.Input<String> replicationTaskId,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'replicationTaskId': replicationTaskId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationTaskId: pulumi.decodeInput(
        map['replicationTaskId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
