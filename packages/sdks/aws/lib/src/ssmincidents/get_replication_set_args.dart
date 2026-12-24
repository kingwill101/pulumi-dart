// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssmincidents_get_replication_set_get_replication_set_args_doc}
/// Arguments for getReplicationSet.
/// {@endtemplate}
/// {@macro pulumi_ssmincidents_get_replication_set_get_replication_set_args_doc}
class const GetReplicationSetArgs({
  /// All tags applied to the replication set.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
