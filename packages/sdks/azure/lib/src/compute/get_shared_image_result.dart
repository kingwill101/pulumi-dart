// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_shared_image_identifier.dart';
import 'get_shared_image_purchase_plan.dart';

/// Result data returned by getSharedImage.
class const GetSharedImageResult({
  /// Specifies if the Shared Image supports Accelerated Network.
  final bool? acceleratedNetworkSupportEnabled,
  final String? architecture,

  /// Specifies if Confidential Virtual Machines enabled. It will enable all the features of trusted, with higher confidentiality features for isolate machines or encrypted data. Available for Gen2 machines.
  final bool? confidentialVmEnabled,

  /// Specifies if supports creation of both Confidential virtual machines and Gen2 virtual machines with standard security from a compatible Gen2 OS disk VHD or Gen2 Managed image.
  final bool? confidentialVmSupported,

  /// The description of this Shared Image.
  final String? description,

  /// The End User Licence Agreement for the Shared Image.
  final String? eula,
  final String? galleryName,

  /// Specifies if the Shared Image supports hibernation.
  final bool? hibernationEnabled,

  /// The generation of HyperV that the Virtual Machine used to create the Shared Image is based on.
  final String? hyperVGeneration,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identifier` block as defined below.
  final List<GetSharedImageIdentifier>? identifiers,

  /// The supported Azure location where the Shared Image Gallery exists.
  final String? location,

  /// (Required) The Purchase Plan Name for this Shared Image.
  final String? name,

  /// The type of Operating System present in this Shared Image.
  final String? osType,

  /// The URI containing the Privacy Statement for this Shared Image.
  final String? privacyStatementUri,

  /// (Optional) A `purchasePlan` block as defined below.
  final List<GetSharedImagePurchasePlan>? purchasePlans,

  /// The URI containing the Release Notes for this Shared Image.
  final String? releaseNoteUri,
  final String? resourceGroupName,

  /// Specifies that the Operating System used inside this Image has not been Generalized (for example, `sysprep` on Windows has not been run).
  final bool? specialized,

  /// A mapping of tags assigned to the Shared Image.
  final Map<String, String>? tags,

  /// Specifies if Trusted Launch has to be enabled for the Virtual Machine created from the Shared Image.
  final bool? trustedLaunchEnabled,

  /// Specifies if supports creation of both Trusted Launch virtual machines and Gen2 virtual machines with standard security created from the Shared Image.
  final bool? trustedLaunchSupported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetworkSupportEnabled': ?acceleratedNetworkSupportEnabled,
      'architecture': ?architecture,
      'confidentialVmEnabled': ?confidentialVmEnabled,
      'confidentialVmSupported': ?confidentialVmSupported,
      'description': ?description,
      'eula': ?eula,
      'galleryName': ?galleryName,
      'hibernationEnabled': ?hibernationEnabled,
      'hyperVGeneration': ?hyperVGeneration,
      'id': ?id,
      'identifiers': ?switch (identifiers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSharedImageIdentifier,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'privacyStatementUri': ?privacyStatementUri,
      'purchasePlans': ?switch (purchasePlans) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSharedImagePurchasePlan,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'releaseNoteUri': ?releaseNoteUri,
      'resourceGroupName': ?resourceGroupName,
      'specialized': ?specialized,
      'tags': ?tags,
      'trustedLaunchEnabled': ?trustedLaunchEnabled,
      'trustedLaunchSupported': ?trustedLaunchSupported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetworkSupportEnabled: pulumi.decodeOptional(
        map['acceleratedNetworkSupportEnabled'],
        pulumi.decodeBool,
      ),
      architecture: pulumi.decodeOptional(
        map['architecture'],
        pulumi.decodeString,
      ),
      confidentialVmEnabled: pulumi.decodeOptional(
        map['confidentialVmEnabled'],
        pulumi.decodeBool,
      ),
      confidentialVmSupported: pulumi.decodeOptional(
        map['confidentialVmSupported'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      eula: pulumi.decodeOptional(map['eula'], pulumi.decodeString),
      galleryName: pulumi.decodeOptional(
        map['galleryName'],
        pulumi.decodeString,
      ),
      hibernationEnabled: pulumi.decodeOptional(
        map['hibernationEnabled'],
        pulumi.decodeBool,
      ),
      hyperVGeneration: pulumi.decodeOptional(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifiers: pulumi.decodeOptional(
        map['identifiers'],
        (value) =>
            pulumi.decodeObjectList(value, GetSharedImageIdentifier.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      privacyStatementUri: pulumi.decodeOptional(
        map['privacyStatementUri'],
        pulumi.decodeString,
      ),
      purchasePlans: pulumi.decodeOptional(
        map['purchasePlans'],
        (value) =>
            pulumi.decodeObjectList(value, GetSharedImagePurchasePlan.fromMap),
      ),
      releaseNoteUri: pulumi.decodeOptional(
        map['releaseNoteUri'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      specialized: pulumi.decodeOptional(map['specialized'], pulumi.decodeBool),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedLaunchEnabled: pulumi.decodeOptional(
        map['trustedLaunchEnabled'],
        pulumi.decodeBool,
      ),
      trustedLaunchSupported: pulumi.decodeOptional(
        map['trustedLaunchSupported'],
        pulumi.decodeBool,
      ),
    );
  }
}
