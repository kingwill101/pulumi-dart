// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_host_group_properties_additional_capabilities.dart';

/// {@template pulumi_compute_dedicated_host_group_args_doc}
/// The set of arguments for DedicatedHostGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_dedicated_host_group_args_doc}
class const DedicatedHostGroupArgs({
  /// Enables or disables a capability on the dedicated host group. Minimum api-version: 2022-03-01.
  final pulumi.Input<DedicatedHostGroupPropertiesAdditionalCapabilities?>?
  additionalCapabilities,

  /// The name of the dedicated host group.
  final pulumi.Input<String?>? hostGroupName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Number of fault domains that the host group can span.
  required final pulumi.Input<int> platformFaultDomainCount,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies whether virtual machines or virtual machine scale sets can be placed automatically on the dedicated host group. Automatic placement means resources are allocated on dedicated hosts, that are chosen by Azure, under the dedicated host group. The value is defaulted to 'false' when not provided. Minimum api-version: 2020-06-01.
  final pulumi.Input<bool?>? supportAutomaticPlacement,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            DedicatedHostGroupPropertiesAdditionalCapabilities,
            Map<String, dynamic>
          >(additionalCapabilities, (value) => value.toMap()),
      'hostGroupName': ?hostGroupName,
      'location': ?location,
      'platformFaultDomainCount': platformFaultDomainCount,
      'resourceGroupName': resourceGroupName,
      'supportAutomaticPlacement': ?supportAutomaticPlacement,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptionalObjectInput(
        map['additionalCapabilities'],
        DedicatedHostGroupPropertiesAdditionalCapabilities.fromMap,
      ),
      hostGroupName: pulumi.decodeOptionalInput(
        map['hostGroupName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      platformFaultDomainCount: pulumi.decodeInput(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      supportAutomaticPlacement: pulumi.decodeOptionalInput(
        map['supportAutomaticPlacement'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
