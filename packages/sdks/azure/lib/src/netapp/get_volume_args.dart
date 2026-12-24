// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_volume_get_volume_args_doc}
/// Arguments for getVolume.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_volume_get_volume_args_doc}
class const GetVolumeArgs({
  /// The name of the NetApp account where the NetApp pool exists.
  required final pulumi.Input<String> accountName,

  /// The name of the NetApp Volume.
  required final pulumi.Input<String> name,

  /// The name of the NetApp pool where the NetApp volume exists.
  required final pulumi.Input<String> poolName,

  /// The Name of the Resource Group where the NetApp Volume exists.
  required final pulumi.Input<String> resourceGroupName,

  /// Volume security style
  final pulumi.Input<String?>? securityStyle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': name,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'securityStyle': ?securityStyle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityStyle: pulumi.decodeOptionalInput(
        map['securityStyle'],
        pulumi.decodeString,
      ),
    );
  }
}
