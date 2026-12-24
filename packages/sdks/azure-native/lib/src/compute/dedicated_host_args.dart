// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_host_license_types.dart';
import 'sku.dart';

/// {@template pulumi_compute_dedicated_host_args_doc}
/// The set of arguments for DedicatedHost.
/// {@endtemplate}
/// {@macro pulumi_compute_dedicated_host_args_doc}
class const DedicatedHostArgs({
  /// Specifies whether the dedicated host should be replaced automatically in case of a failure. The value is defaulted to 'true' when not provided.
  final pulumi.Input<bool?>? autoReplaceOnFailure,

  /// The name of the dedicated host group.
  required final pulumi.Input<String> hostGroupName,

  /// The name of the dedicated host.
  final pulumi.Input<String?>? hostName,

  /// Specifies the software license type that will be applied to the VMs deployed on the dedicated host. Possible values are: **None,** **Windows_Server_Hybrid,** **Windows_Server_Perpetual.** The default value is: **None.**
  final pulumi.Input<DedicatedHostLicenseTypes?>? licenseType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Fault domain of the dedicated host within a dedicated host group.
  final pulumi.Input<int?>? platformFaultDomain,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SKU of the dedicated host for Hardware Generation and VM family. Only name is required to be set. List Microsoft.Compute SKUs for a list of possible values.
  required final pulumi.Input<Sku> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoReplaceOnFailure': ?autoReplaceOnFailure,
      'hostGroupName': hostGroupName,
      'hostName': ?hostName,
      'licenseType':
          ?pulumi.Input.mapOptionalInputValue<
            DedicatedHostLicenseTypes,
            String
          >(licenseType, (value) => value.wireValue),
      'location': ?location,
      'platformFaultDomain': ?platformFaultDomain,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoReplaceOnFailure: pulumi.decodeOptionalInput(
        map['autoReplaceOnFailure'],
        pulumi.decodeBool,
      ),
      hostGroupName: pulumi.decodeInput(
        map['hostGroupName'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeEnumOptionalInput(
        map['licenseType'],
        DedicatedHostLicenseTypes.fromValue,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      platformFaultDomain: pulumi.decodeOptionalInput(
        map['platformFaultDomain'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
