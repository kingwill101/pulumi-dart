// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZoneVirtualNetworkLink resources.
class const ZoneVirtualNetworkLinkState({
  /// The name of the Private DNS Zone Virtual Network Link. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Private DNS zone (without a terminating dot). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateDnsZoneName,

  /// Is auto-registration of virtual machine records in the virtual network in the Private DNS zone enabled? Defaults to `false`.
  final pulumi.Input<bool?>? registrationEnabled,

  /// Specifies the resolution policy of the Private DNS Zone Virtual Network Link. Possible values are `Default` and `NxDomainRedirect`.
  final pulumi.Input<String?>? resolutionPolicy,

  /// Specifies the resource group where the Private DNS Zone exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Virtual Network that should be linked to the DNS Zone. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'privateDnsZoneName': ?privateDnsZoneName,
      'registrationEnabled': ?registrationEnabled,
      'resolutionPolicy': ?resolutionPolicy,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateDnsZoneName: pulumi.decodeOptionalInput(
        map['privateDnsZoneName'],
        pulumi.decodeString,
      ),
      registrationEnabled: pulumi.decodeOptionalInput(
        map['registrationEnabled'],
        pulumi.decodeBool,
      ),
      resolutionPolicy: pulumi.decodeOptionalInput(
        map['resolutionPolicy'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
