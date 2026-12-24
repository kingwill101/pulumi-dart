// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acl.dart';
import 'iscsi_lun.dart';

/// {@template pulumi_storagepool_iscsi_target_args_doc}
/// The set of arguments for IscsiTarget.
/// {@endtemplate}
/// {@macro pulumi_storagepool_iscsi_target_args_doc}
class const IscsiTargetArgs({
  /// Mode for Target connectivity.
  required final pulumi.Input<dynamic> aclMode,

  /// The name of the Disk Pool.
  required final pulumi.Input<String> diskPoolName,

  /// The name of the iSCSI Target.
  final pulumi.Input<String?>? iscsiTargetName,

  /// List of LUNs to be exposed through iSCSI Target.
  final pulumi.Input<List<IscsiLun>?>? luns,

  /// Azure resource id. Indicates if this resource is managed by another Azure resource.
  final pulumi.Input<String?>? managedBy,

  /// List of Azure resource ids that manage this resource.
  final pulumi.Input<List<String>?>? managedByExtended,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Access Control List (ACL) for an iSCSI Target; defines LUN masking policy
  final pulumi.Input<List<Acl>?>? staticAcls,

  /// iSCSI Target IQN (iSCSI Qualified Name); example: "iqn.2005-03.org.iscsi:server".
  final pulumi.Input<String?>? targetIqn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclMode': aclMode,
      'diskPoolName': diskPoolName,
      'iscsiTargetName': ?iscsiTargetName,
      'luns':
          ?pulumi.Input.mapOptionalInputValue<
            List<IscsiLun>,
            List<Map<String, dynamic>>
          >(
            luns,
            (value) => pulumi.Input.encodeList<IscsiLun, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'managedBy': ?managedBy,
      'managedByExtended': ?managedByExtended,
      'resourceGroupName': resourceGroupName,
      'staticAcls':
          ?pulumi.Input.mapOptionalInputValue<
            List<Acl>,
            List<Map<String, dynamic>>
          >(
            staticAcls,
            (value) => pulumi.Input.encodeList<Acl, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'targetIqn': ?targetIqn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclMode: pulumi.decodeInput(map['aclMode'], (value) => value),
      diskPoolName: pulumi.decodeInput(
        map['diskPoolName'],
        pulumi.decodeString,
      ),
      iscsiTargetName: pulumi.decodeOptionalInput(
        map['iscsiTargetName'],
        pulumi.decodeString,
      ),
      luns: pulumi.decodeOptionalInput(
        map['luns'],
        (value) => pulumi.decodeObjectList(value, IscsiLun.fromMap),
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      managedByExtended: pulumi.decodeOptionalInput(
        map['managedByExtended'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      staticAcls: pulumi.decodeOptionalInput(
        map['staticAcls'],
        (value) => pulumi.decodeObjectList(value, Acl.fromMap),
      ),
      targetIqn: pulumi.decodeOptionalInput(
        map['targetIqn'],
        pulumi.decodeString,
      ),
    );
  }
}
