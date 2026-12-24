// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_reference_with_hints_response.dart';

/// Result data returned by getMachineGroup.
class const GetMachineGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Count of machines in this group. The value of count may be bigger than the number of machines in case of the group has been truncated due to exceeding the max number of machines a group can handle.
  final int? count,

  /// User defined name for the group
  final String? displayName,

  /// Resource ETAG.
  final String? etag,

  /// Type of the machine group
  final String? groupType,

  /// Resource identifier.
  final String? id,

  /// Additional resource type qualifier.
  /// Expected value is 'machineGroup'.
  final String? kind,

  /// References of the machines in this group. The hints within each reference do not represent the current value of the corresponding fields. They are a snapshot created during the last time the machine group was updated.
  final List<MachineReferenceWithHintsResponse>? machines,

  /// Resource name.
  final String? name,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'count': ?count,
      'displayName': ?displayName,
      'etag': ?etag,
      'groupType': ?groupType,
      'id': ?id,
      'kind': ?kind,
      'machines': ?switch (machines) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MachineReferenceWithHintsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      count: pulumi.decodeOptional(map['count'], pulumi.decodeInt),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      groupType: pulumi.decodeOptional(map['groupType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      machines: pulumi.decodeOptional(
        map['machines'],
        (value) => pulumi.decodeObjectList(
          value,
          MachineReferenceWithHintsResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
