// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_group_wsfc_domain_profile.dart';

/// {@template pulumi_mssql_virtual_machine_group_virtual_machine_group_args_doc}
/// The set of arguments for VirtualMachineGroup.
/// {@endtemplate}
/// {@macro pulumi_mssql_virtual_machine_group_virtual_machine_group_args_doc}
class const VirtualMachineGroupArgs({
  /// The Azure Region where the Microsoft SQL Virtual Machine Group should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for the Microsoft SQL Virtual Machine Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Microsoft SQL Virtual Machine Group should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The offer type of the marketplace image cluster to be used by the SQL Virtual Machine Group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sqlImageOffer,

  /// The sku type of the marketplace image cluster to be used by the SQL Virtual Machine Group. Possible values are `Developer` and `Enterprise`.
  required final pulumi.Input<String> sqlImageSku,

  /// A mapping of tags which should be assigned to the Microsoft SQL Virtual Machine Group.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `wsfcDomainProfile` block as defined below.
  required final pulumi.Input<VirtualMachineGroupWsfcDomainProfile>
  wsfcDomainProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sqlImageOffer': sqlImageOffer,
      'sqlImageSku': sqlImageSku,
      'tags': ?tags,
      'wsfcDomainProfile':
          pulumi.Input.mapInputValue<
            VirtualMachineGroupWsfcDomainProfile,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlImageOffer: pulumi.decodeInput(
        map['sqlImageOffer'],
        pulumi.decodeString,
      ),
      sqlImageSku: pulumi.decodeInput(map['sqlImageSku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      wsfcDomainProfile: pulumi.decodeObjectInput(
        map['wsfcDomainProfile'],
        VirtualMachineGroupWsfcDomainProfile.fromMap,
      ),
    );
  }
}
