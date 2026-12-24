// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shared_image_identifier.dart';
import 'shared_image_purchase_plan.dart';

/// {@template pulumi_compute_shared_image_shared_image_args_doc}
/// The set of arguments for SharedImage.
/// {@endtemplate}
/// {@macro pulumi_compute_shared_image_shared_image_args_doc}
class const SharedImageArgs({
  /// Specifies if the Shared Image supports Accelerated Network. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? acceleratedNetworkSupportEnabled,

  /// CPU architecture supported by an OS. Possible values are `x64` and `Arm64`. Defaults to `x64`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? architecture,

  /// Specifies if Confidential Virtual Machines enabled. It will enable all the features of trusted, with higher confidentiality features for isolate machines or encrypted data. Available for Gen2 machines. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Only one of `trustedLaunchSupported`, `trustedLaunchEnabled`, `confidentialVmSupported` and `confidentialVmEnabled` can be specified.
  final pulumi.Input<bool?>? confidentialVmEnabled,

  /// Specifies if supports creation of both Confidential virtual machines and Gen2 virtual machines with standard security from a compatible Gen2 OS disk VHD or Gen2 Managed image. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? confidentialVmSupported,

  /// A description of this Shared Image.
  final pulumi.Input<String?>? description,

  /// Specifies if the Shared Image supports NVMe disks. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? diskControllerTypeNvmeEnabled,

  /// One or more Disk Types not allowed for the Image. Possible values include `Standard_LRS` and `Premium_LRS`.
  final pulumi.Input<List<String>?>? diskTypesNotAlloweds,

  /// The end of life date in RFC3339 format of the Image.
  final pulumi.Input<String?>? endOfLifeDate,

  /// The End User Licence Agreement for the Shared Image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? eula,

  /// Specifies the name of the Shared Image Gallery in which this Shared Image should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> galleryName,

  /// Specifies if the Shared Image supports hibernation. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? hibernationEnabled,

  /// The generation of HyperV that the Virtual Machine used to create the Shared Image is based on. Possible values are `V1` and `V2`. Defaults to `V1`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hyperVGeneration,

  /// An `identifier` block as defined below.
  required final pulumi.Input<SharedImageIdentifier> identifier,

  /// Specifies the supported Azure location where the Shared Image Gallery exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Maximum memory in GB recommended for the Image.
  final pulumi.Input<int?>? maxRecommendedMemoryInGb,

  /// Maximum count of vCPUs recommended for the Image.
  final pulumi.Input<int?>? maxRecommendedVcpuCount,

  /// Minimum memory in GB recommended for the Image.
  final pulumi.Input<int?>? minRecommendedMemoryInGb,

  /// Minimum count of vCPUs recommended for the Image.
  final pulumi.Input<int?>? minRecommendedVcpuCount,

  /// Specifies the name of the Shared Image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The type of Operating System present in this Shared Image. Possible values are `Linux` and `Windows`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> osType,

  /// The URI containing the Privacy Statement associated with this Shared Image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privacyStatementUri,

  /// A `purchasePlan` block as defined below.
  final pulumi.Input<SharedImagePurchasePlan?>? purchasePlan,

  /// The URI containing the Release Notes associated with this Shared Image.
  final pulumi.Input<String?>? releaseNoteUri,

  /// The name of the resource group in which the Shared Image Gallery exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies that the Operating System used inside this Image has not been Generalized (for example, `sysprep` on Windows has not been run). Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** It's recommended to Generalize images where possible - Specialized Images reuse the same UUID internally within each Virtual Machine, which can have unintended side-effects.
  final pulumi.Input<bool?>? specialized,

  /// A mapping of tags to assign to the Shared Image.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies if Trusted Launch has to be enabled for the Virtual Machine created from the Shared Image. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? trustedLaunchEnabled,

  /// Specifies if supports creation of both Trusted Launch virtual machines and Gen2 virtual machines with standard security created from the Shared Image. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? trustedLaunchSupported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetworkSupportEnabled': ?acceleratedNetworkSupportEnabled,
      'architecture': ?architecture,
      'confidentialVmEnabled': ?confidentialVmEnabled,
      'confidentialVmSupported': ?confidentialVmSupported,
      'description': ?description,
      'diskControllerTypeNvmeEnabled': ?diskControllerTypeNvmeEnabled,
      'diskTypesNotAlloweds': ?diskTypesNotAlloweds,
      'endOfLifeDate': ?endOfLifeDate,
      'eula': ?eula,
      'galleryName': galleryName,
      'hibernationEnabled': ?hibernationEnabled,
      'hyperVGeneration': ?hyperVGeneration,
      'identifier':
          pulumi.Input.mapInputValue<
            SharedImageIdentifier,
            Map<String, dynamic>
          >(identifier, (value) => value.toMap()),
      'location': ?location,
      'maxRecommendedMemoryInGb': ?maxRecommendedMemoryInGb,
      'maxRecommendedVcpuCount': ?maxRecommendedVcpuCount,
      'minRecommendedMemoryInGb': ?minRecommendedMemoryInGb,
      'minRecommendedVcpuCount': ?minRecommendedVcpuCount,
      'name': ?name,
      'osType': osType,
      'privacyStatementUri': ?privacyStatementUri,
      'purchasePlan':
          ?pulumi.Input.mapOptionalInputValue<
            SharedImagePurchasePlan,
            Map<String, dynamic>
          >(purchasePlan, (value) => value.toMap()),
      'releaseNoteUri': ?releaseNoteUri,
      'resourceGroupName': resourceGroupName,
      'specialized': ?specialized,
      'tags': ?tags,
      'trustedLaunchEnabled': ?trustedLaunchEnabled,
      'trustedLaunchSupported': ?trustedLaunchSupported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetworkSupportEnabled: pulumi.decodeOptionalInput(
        map['acceleratedNetworkSupportEnabled'],
        pulumi.decodeBool,
      ),
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      confidentialVmEnabled: pulumi.decodeOptionalInput(
        map['confidentialVmEnabled'],
        pulumi.decodeBool,
      ),
      confidentialVmSupported: pulumi.decodeOptionalInput(
        map['confidentialVmSupported'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskControllerTypeNvmeEnabled: pulumi.decodeOptionalInput(
        map['diskControllerTypeNvmeEnabled'],
        pulumi.decodeBool,
      ),
      diskTypesNotAlloweds: pulumi.decodeOptionalInput(
        map['diskTypesNotAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      eula: pulumi.decodeOptionalInput(map['eula'], pulumi.decodeString),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      hibernationEnabled: pulumi.decodeOptionalInput(
        map['hibernationEnabled'],
        pulumi.decodeBool,
      ),
      hyperVGeneration: pulumi.decodeOptionalInput(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeObjectInput(
        map['identifier'],
        SharedImageIdentifier.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxRecommendedMemoryInGb: pulumi.decodeOptionalInput(
        map['maxRecommendedMemoryInGb'],
        pulumi.decodeInt,
      ),
      maxRecommendedVcpuCount: pulumi.decodeOptionalInput(
        map['maxRecommendedVcpuCount'],
        pulumi.decodeInt,
      ),
      minRecommendedMemoryInGb: pulumi.decodeOptionalInput(
        map['minRecommendedMemoryInGb'],
        pulumi.decodeInt,
      ),
      minRecommendedVcpuCount: pulumi.decodeOptionalInput(
        map['minRecommendedVcpuCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      privacyStatementUri: pulumi.decodeOptionalInput(
        map['privacyStatementUri'],
        pulumi.decodeString,
      ),
      purchasePlan: pulumi.decodeOptionalObjectInput(
        map['purchasePlan'],
        SharedImagePurchasePlan.fromMap,
      ),
      releaseNoteUri: pulumi.decodeOptionalInput(
        map['releaseNoteUri'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      specialized: pulumi.decodeOptionalInput(
        map['specialized'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedLaunchEnabled: pulumi.decodeOptionalInput(
        map['trustedLaunchEnabled'],
        pulumi.decodeBool,
      ),
      trustedLaunchSupported: pulumi.decodeOptionalInput(
        map['trustedLaunchSupported'],
        pulumi.decodeBool,
      ),
    );
  }
}
