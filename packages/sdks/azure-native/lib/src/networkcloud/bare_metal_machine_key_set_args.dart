// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'key_set_user.dart';

/// {@template pulumi_networkcloud_bare_metal_machine_key_set_args_doc}
/// The set of arguments for BareMetalMachineKeySet.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_bare_metal_machine_key_set_args_doc}
class const BareMetalMachineKeySetArgs({
  /// The object ID of Azure Active Directory group that all users in the list must be in for access to be granted. Users that are not in the group will not have access.
  required final pulumi.Input<String> azureGroupId,

  /// The name of the bare metal machine key set.
  final pulumi.Input<String?>? bareMetalMachineKeySetName,

  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The date and time after which the users in this key set will be removed from the bare metal machines.
  required final pulumi.Input<String> expiration,

  /// The extended location of the cluster associated with the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The list of IP addresses of jump hosts with management network access from which a login will be allowed for the users.
  required final pulumi.Input<List<String>> jumpHostsAllowed,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the group that users will be assigned to on the operating system of the machines.
  final pulumi.Input<String?>? osGroupName,

  /// The access level allowed for the users in this key set.
  required final pulumi.Input<dynamic> privilegeLevel,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The unique list of permitted users.
  required final pulumi.Input<List<KeySetUser>> userList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureGroupId': azureGroupId,
      'bareMetalMachineKeySetName': ?bareMetalMachineKeySetName,
      'clusterName': clusterName,
      'expiration': expiration,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'jumpHostsAllowed': jumpHostsAllowed,
      'location': ?location,
      'osGroupName': ?osGroupName,
      'privilegeLevel': privilegeLevel,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'userList':
          pulumi.Input.mapInputValue<
            List<KeySetUser>,
            List<Map<String, dynamic>>
          >(
            userList,
            (value) =>
                pulumi.Input.encodeList<KeySetUser, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureGroupId: pulumi.decodeInput(
        map['azureGroupId'],
        pulumi.decodeString,
      ),
      bareMetalMachineKeySetName: pulumi.decodeOptionalInput(
        map['bareMetalMachineKeySetName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      expiration: pulumi.decodeInput(map['expiration'], pulumi.decodeString),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      jumpHostsAllowed: pulumi.decodeInput(
        map['jumpHostsAllowed'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      osGroupName: pulumi.decodeOptionalInput(
        map['osGroupName'],
        pulumi.decodeString,
      ),
      privilegeLevel: pulumi.decodeInput(
        map['privilegeLevel'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userList: pulumi.decodeInput(
        map['userList'],
        (value) => pulumi.decodeObjectList(value, KeySetUser.fromMap),
      ),
    );
  }
}
