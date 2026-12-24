// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_virtual_machine_gallery_image_reference.dart';
import 'linux_virtual_machine_inbound_nat_rule.dart';

/// Input properties used for looking up and filtering LinuxVirtualMachine resources.
class const LinuxVirtualMachineState({
  /// Can this Virtual Machine be claimed by users? Defaults to `true`.
  final pulumi.Input<bool?>? allowClaim,

  /// Should the Virtual Machine be created without a Public IP Address? Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? disallowPublicIpAddress,

  /// The FQDN of the Virtual Machine.
  final pulumi.Input<String?>? fqdn,

  /// A `galleryImageReference` block as defined below.
  final pulumi.Input<LinuxVirtualMachineGalleryImageReference?>?
  galleryImageReference,

  /// One or more `inboundNatRule` blocks as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** If any `inboundNatRule` blocks are specified then `disallowPublicIpAddress` must be set to `true`.
  final pulumi.Input<List<LinuxVirtualMachineInboundNatRule>?>? inboundNatRules,

  /// Specifies the name of the Dev Test Lab in which the Virtual Machine should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? labName,

  /// The name of a Subnet within the Dev Test Virtual Network where this machine should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? labSubnetName,

  /// The ID of the Dev Test Virtual Network where this Virtual Machine should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? labVirtualNetworkId,

  /// Specifies the supported Azure location where the Dev Test Lab exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Dev Test Machine. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The validation requirements for the Name change based on the `osType` used in this Virtual Machine. For a Linux VM the name must be between 1-62 characters, and for a Windows VM the name must be between 1-15 characters. It must begin and end with a letter or number, and cannot be all numbers.
  final pulumi.Input<String?>? name,

  /// Any notes about the Virtual Machine.
  final pulumi.Input<String?>? notes,

  /// The Password associated with the `username` used to login to this Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? password,

  /// The name of the resource group in which the Dev Test Lab resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Machine Size to use for this Virtual Machine, such as `Standard_D4_v5`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? size,

  /// The SSH Key associated with the `username` used to login to this Virtual Machine. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** One or either `password` or `sshKey` must be specified.
  final pulumi.Input<String?>? sshKey,

  /// The type of Storage to use on this Virtual Machine. Possible values are `Standard` and `Premium`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageType,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The unique immutable identifier of the Virtual Machine.
  final pulumi.Input<String?>? uniqueIdentifier,

  /// The Username associated with the local administrator on this Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowClaim': ?allowClaim,
      'disallowPublicIpAddress': ?disallowPublicIpAddress,
      'fqdn': ?fqdn,
      'galleryImageReference':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineGalleryImageReference,
            Map<String, dynamic>
          >(galleryImageReference, (value) => value.toMap()),
      'inboundNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxVirtualMachineInboundNatRule>,
            List<Map<String, dynamic>>
          >(
            inboundNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxVirtualMachineInboundNatRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labName': ?labName,
      'labSubnetName': ?labSubnetName,
      'labVirtualNetworkId': ?labVirtualNetworkId,
      'location': ?location,
      'name': ?name,
      'notes': ?notes,
      'password': ?password,
      'resourceGroupName': ?resourceGroupName,
      'size': ?size,
      'sshKey': ?sshKey,
      'storageType': ?storageType,
      'tags': ?tags,
      'uniqueIdentifier': ?uniqueIdentifier,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowClaim: pulumi.decodeOptionalInput(
        map['allowClaim'],
        pulumi.decodeBool,
      ),
      disallowPublicIpAddress: pulumi.decodeOptionalInput(
        map['disallowPublicIpAddress'],
        pulumi.decodeBool,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      galleryImageReference: pulumi.decodeOptionalObjectInput(
        map['galleryImageReference'],
        LinuxVirtualMachineGalleryImageReference.fromMap,
      ),
      inboundNatRules: pulumi.decodeOptionalInput(
        map['inboundNatRules'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxVirtualMachineInboundNatRule.fromMap,
        ),
      ),
      labName: pulumi.decodeOptionalInput(map['labName'], pulumi.decodeString),
      labSubnetName: pulumi.decodeOptionalInput(
        map['labSubnetName'],
        pulumi.decodeString,
      ),
      labVirtualNetworkId: pulumi.decodeOptionalInput(
        map['labVirtualNetworkId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      sshKey: pulumi.decodeOptionalInput(map['sshKey'], pulumi.decodeString),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uniqueIdentifier: pulumi.decodeOptionalInput(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
