// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_replication_rule.dart';

/// Input properties used for looking up and filtering ObjectReplication resources.
class const ObjectReplicationState({
  /// The ID of the Object Replication in the destination storage account.
  final pulumi.Input<String?>? destinationObjectReplicationId,

  /// The ID of the destination storage account. Changing this forces a new Storage Object Replication to be created.
  final pulumi.Input<String?>? destinationStorageAccountId,

  /// Whether metrics are enabled for this object replication. Defaults to `false`.
  final pulumi.Input<bool?>? metricsEnabled,

  /// One or more `rules` blocks as defined below.
  final pulumi.Input<List<ObjectReplicationRule>?>? rules,

  /// The ID of the Object Replication in the source storage account.
  final pulumi.Input<String?>? sourceObjectReplicationId,

  /// The ID of the source storage account. Changing this forces a new Storage Object Replication to be created.
  final pulumi.Input<String?>? sourceStorageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationObjectReplicationId': ?destinationObjectReplicationId,
      'destinationStorageAccountId': ?destinationStorageAccountId,
      'metricsEnabled': ?metricsEnabled,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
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
      'sourceObjectReplicationId': ?sourceObjectReplicationId,
      'sourceStorageAccountId': ?sourceStorageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationObjectReplicationId: pulumi.decodeOptionalInput(
        map['destinationObjectReplicationId'],
        pulumi.decodeString,
      ),
      destinationStorageAccountId: pulumi.decodeOptionalInput(
        map['destinationStorageAccountId'],
        pulumi.decodeString,
      ),
      metricsEnabled: pulumi.decodeOptionalInput(
        map['metricsEnabled'],
        pulumi.decodeBool,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, ObjectReplicationRule.fromMap),
      ),
      sourceObjectReplicationId: pulumi.decodeOptionalInput(
        map['sourceObjectReplicationId'],
        pulumi.decodeString,
      ),
      sourceStorageAccountId: pulumi.decodeOptionalInput(
        map['sourceStorageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
