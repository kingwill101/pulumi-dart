// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the public IP address resource settings.
class const PublicIPAddressResourceSettingsResponse({
  /// Gets or sets the domain name label.
  final pulumi.Input<String?>? domainNameLabel,

  /// Gets or sets the fully qualified domain name.
  final pulumi.Input<String?>? fqdn,

  /// Gets or sets public IP allocation method.
  final pulumi.Input<String?>? publicIpAllocationMethod,

  /// The resource type. For example, the value can be Microsoft.Compute/virtualMachines.
  /// Expected value is 'Microsoft.Network/publicIPAddresses'.
  required final pulumi.Input<String> resourceType,

  /// Gets or sets public IP sku.
  final pulumi.Input<String?>? sku,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the target resource group name.
  final pulumi.Input<String?>? targetResourceGroupName,

  /// Gets or sets the target Resource name.
  final pulumi.Input<String?>? targetResourceName,

  /// Gets or sets public IP zones.
  final pulumi.Input<String?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNameLabel': ?domainNameLabel,
      'fqdn': ?fqdn,
      'publicIpAllocationMethod': ?publicIpAllocationMethod,
      'resourceType': resourceType,
      'sku': ?sku,
      'tags': ?tags,
      'targetResourceGroupName': ?targetResourceGroupName,
      'targetResourceName': ?targetResourceName,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNameLabel: pulumi.decodeOptionalInput(
        map['domainNameLabel'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      publicIpAllocationMethod: pulumi.decodeOptionalInput(
        map['publicIpAllocationMethod'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceGroupName: pulumi.decodeOptionalInput(
        map['targetResourceGroupName'],
        pulumi.decodeString,
      ),
      targetResourceName: pulumi.decodeOptionalInput(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(map['zones'], pulumi.decodeString),
    );
  }
}
