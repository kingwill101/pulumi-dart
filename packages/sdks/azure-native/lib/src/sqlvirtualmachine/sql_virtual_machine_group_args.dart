// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wsfc_domain_profile.dart';

/// {@template pulumi_sqlvirtualmachine_sql_virtual_machine_group_args_doc}
/// The set of arguments for SqlVirtualMachineGroup.
/// {@endtemplate}
/// {@macro pulumi_sqlvirtualmachine_sql_virtual_machine_group_args_doc}
class const SqlVirtualMachineGroupArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SQL image offer. Examples may include SQL2016-WS2016, SQL2017-WS2016.
  final pulumi.Input<String?>? sqlImageOffer,

  /// SQL image sku.
  final pulumi.Input<dynamic>? sqlImageSku,

  /// Name of the SQL virtual machine group.
  final pulumi.Input<String?>? sqlVirtualMachineGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Cluster Active Directory domain profile.
  final pulumi.Input<WsfcDomainProfile?>? wsfcDomainProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sqlImageOffer': ?sqlImageOffer,
      'sqlImageSku': ?sqlImageSku,
      'sqlVirtualMachineGroupName': ?sqlVirtualMachineGroupName,
      'tags': ?tags,
      'wsfcDomainProfile':
          ?pulumi.Input.mapOptionalInputValue<
            WsfcDomainProfile,
            Map<String, dynamic>
          >(wsfcDomainProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlImageOffer: pulumi.decodeOptionalInput(
        map['sqlImageOffer'],
        pulumi.decodeString,
      ),
      sqlImageSku: pulumi.decodeOptionalInput(
        map['sqlImageSku'],
        (value) => value,
      ),
      sqlVirtualMachineGroupName: pulumi.decodeOptionalInput(
        map['sqlVirtualMachineGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      wsfcDomainProfile: pulumi.decodeOptionalObjectInput(
        map['wsfcDomainProfile'],
        WsfcDomainProfile.fromMap,
      ),
    );
  }
}
