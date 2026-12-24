// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_bridge_appliance_identity.dart';

/// {@template pulumi_arc_resource_bridge_appliance_resource_bridge_appliance_args_doc}
/// The set of arguments for ResourceBridgeAppliance.
/// {@endtemplate}
/// {@macro pulumi_arc_resource_bridge_appliance_resource_bridge_appliance_args_doc}
class const ResourceBridgeApplianceArgs({
  /// Specifies a supported Fabric/Infrastructure for this Arc Resource Bridge Appliance. The possible value is `AKSEdge`.
  required final pulumi.Input<String> distro,

  /// An `identity` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ResourceBridgeApplianceIdentity> identity,

  /// The infrastructure provider about the connected Arc Resource Bridge Appliance. Possible values are `HCI`,`SCVMM` and `VMWare`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> infrastructureProvider,

  /// The Azure Region where the Arc Resource Bridge Appliance should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The Name which should be used for this Arc Resource Bridge Appliance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The `publicKeyBase64` is an RSA public key in PKCS1 format encoded in base64. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? publicKeyBase64,

  /// Specifies the resource group where the Arc Resource Bridge Appliance exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Arc Resource Bridge Appliance.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distro': distro,
      'identity':
          pulumi.Input.mapInputValue<
            ResourceBridgeApplianceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'infrastructureProvider': infrastructureProvider,
      'location': ?location,
      'name': ?name,
      'publicKeyBase64': ?publicKeyBase64,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distro: pulumi.decodeInput(map['distro'], pulumi.decodeString),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        ResourceBridgeApplianceIdentity.fromMap,
      ),
      infrastructureProvider: pulumi.decodeInput(
        map['infrastructureProvider'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicKeyBase64: pulumi.decodeOptionalInput(
        map['publicKeyBase64'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
