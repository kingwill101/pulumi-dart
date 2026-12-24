// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_lock_owner_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagementLockAtResourceGroupLevel.
class const GetManagementLockAtResourceGroupLevelResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource ID of the lock.
  final String? id,

  /// The level of the lock. Possible values are: NotSpecified, CanNotDelete, ReadOnly. CanNotDelete means authorized users are able to read and modify the resources, but not delete. ReadOnly means authorized users can only read from a resource, but they can't modify or delete it.
  final String? level,

  /// The name of the lock.
  final String? name,

  /// Notes about the lock. Maximum of 512 characters.
  final String? notes,

  /// The owners of the lock.
  final List<ManagementLockOwnerResponse>? owners,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The resource type of the lock - Microsoft.Authorization/locks.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'level': ?level,
      'name': ?name,
      'notes': ?notes,
      'owners': ?switch (owners) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagementLockOwnerResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      level: pulumi.decodeOptional(map['level'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      owners: pulumi.decodeOptional(
        map['owners'],
        (value) =>
            pulumi.decodeObjectList(value, ManagementLockOwnerResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
