// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_replication_rule.dart';

/// {@template pulumi_storage_object_replication_object_replication_args_doc}
/// The set of arguments for ObjectReplication.
/// {@endtemplate}
/// {@macro pulumi_storage_object_replication_object_replication_args_doc}
class const ObjectReplicationArgs({
  /// The ID of the destination storage account. Changing this forces a new Storage Object Replication to be created.
  required final pulumi.Input<String> destinationStorageAccountId,

  /// Whether metrics are enabled for this object replication. Defaults to `false`.
  final pulumi.Input<bool?>? metricsEnabled,

  /// One or more `rules` blocks as defined below.
  required final pulumi.Input<List<ObjectReplicationRule>> rules,

  /// The ID of the source storage account. Changing this forces a new Storage Object Replication to be created.
  required final pulumi.Input<String> sourceStorageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationStorageAccountId': destinationStorageAccountId,
      'metricsEnabled': ?metricsEnabled,
      'rules':
          pulumi.Input.mapInputValue<
            List<ObjectReplicationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ObjectReplicationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceStorageAccountId': sourceStorageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationStorageAccountId: pulumi.decodeInput(
        map['destinationStorageAccountId'],
        pulumi.decodeString,
      ),
      metricsEnabled: pulumi.decodeOptionalInput(
        map['metricsEnabled'],
        pulumi.decodeBool,
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, ObjectReplicationRule.fromMap),
      ),
      sourceStorageAccountId: pulumi.decodeInput(
        map['sourceStorageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
