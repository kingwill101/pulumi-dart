// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'key_set_user_response.dart';
import 'key_set_user_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getBareMetalMachineKeySet.
class const GetBareMetalMachineKeySetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The object ID of Azure Active Directory group that all users in the list must be in for access to be granted. Users that are not in the group will not have access.
  final String? azureGroupId,

  /// The more detailed status of the key set.
  final String? detailedStatus,

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage,

  /// Resource ETag.
  final String? etag,

  /// The date and time after which the users in this key set will be removed from the bare metal machines.
  final String? expiration,

  /// The extended location of the cluster associated with the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The list of IP addresses of jump hosts with management network access from which a login will be allowed for the users.
  final List<String>? jumpHostsAllowed,

  /// The last time this key set was validated.
  final String? lastValidation,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The name of the group that users will be assigned to on the operating system of the machines.
  final String? osGroupName,

  /// The access level allowed for the users in this key set.
  final String? privilegeLevel,

  /// The provisioning state of the bare metal machine key set.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique list of permitted users.
  final List<KeySetUserResponse>? userList,

  /// The status evaluation of each user.
  final List<KeySetUserStatusResponse>? userListStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureGroupId': ?azureGroupId,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'expiration': ?expiration,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'jumpHostsAllowed': ?jumpHostsAllowed,
      'lastValidation': ?lastValidation,
      'location': ?location,
      'name': ?name,
      'osGroupName': ?osGroupName,
      'privilegeLevel': ?privilegeLevel,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'userList': ?switch (userList) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<KeySetUserResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'userListStatus': ?switch (userListStatus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KeySetUserStatusResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureGroupId: pulumi.decodeOptional(
        map['azureGroupId'],
        pulumi.decodeString,
      ),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expiration: pulumi.decodeOptional(map['expiration'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jumpHostsAllowed: pulumi.decodeOptional(
        map['jumpHostsAllowed'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastValidation: pulumi.decodeOptional(
        map['lastValidation'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osGroupName: pulumi.decodeOptional(
        map['osGroupName'],
        pulumi.decodeString,
      ),
      privilegeLevel: pulumi.decodeOptional(
        map['privilegeLevel'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userList: pulumi.decodeOptional(
        map['userList'],
        (value) => pulumi.decodeObjectList(value, KeySetUserResponse.fromMap),
      ),
      userListStatus: pulumi.decodeOptional(
        map['userListStatus'],
        (value) =>
            pulumi.decodeObjectList(value, KeySetUserStatusResponse.fromMap),
      ),
    );
  }
}
