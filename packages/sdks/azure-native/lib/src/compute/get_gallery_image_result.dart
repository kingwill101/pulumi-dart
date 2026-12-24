// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disallowed_response.dart';
import 'gallery_image_feature_response.dart';
import 'gallery_image_identifier_response.dart';
import 'image_purchase_plan_response.dart';
import 'recommended_machine_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGalleryImage.
class const GetGalleryImageResult({
  /// Optional. Must be set to true if the gallery image features are being updated.
  final bool? allowUpdateImage,

  /// The architecture of the image. Applicable to OS disks only.
  final String? architecture,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The description of this gallery image definition resource. This property is updatable.
  final String? description,

  /// Describes the disallowed disk types.
  final DisallowedResponse? disallowed,

  /// The end of life date of the gallery image definition. This property can be used for decommissioning purposes. This property is updatable.
  final String? endOfLifeDate,

  /// The Eula agreement for the gallery image definition.
  final String? eula,

  /// A list of gallery image features.
  final List<GalleryImageFeatureResponse>? features,

  /// The hypervisor generation of the Virtual Machine. Applicable to OS disks only.
  final String? hyperVGeneration,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// This is the gallery image definition identifier.
  final GalleryImageIdentifierResponse? identifier,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// This property allows the user to specify whether the virtual machines created under this image are 'Generalized' or 'Specialized'.
  final String? osState,

  /// This property allows you to specify the type of the OS that is included in the disk when creating a VM from a managed image. Possible values are: **Windows,** **Linux.**
  final String? osType,

  /// The privacy statement uri.
  final String? privacyStatementUri,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// Describes the gallery image definition purchase plan. This is used by marketplace images.
  final ImagePurchasePlanResponse? purchasePlan,

  /// The properties describe the recommended machine configuration for this Image Definition. These properties are updatable.
  final RecommendedMachineConfigurationResponse? recommended,

  /// The release note uri.
  final String? releaseNoteUri,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowUpdateImage': ?allowUpdateImage,
      'architecture': ?architecture,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'disallowed': ?disallowed?.toMap(),
      'endOfLifeDate': ?endOfLifeDate,
      'eula': ?eula,
      'features': ?switch (features) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GalleryImageFeatureResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'hyperVGeneration': ?hyperVGeneration,
      'id': ?id,
      'identifier': ?identifier?.toMap(),
      'location': ?location,
      'name': ?name,
      'osState': ?osState,
      'osType': ?osType,
      'privacyStatementUri': ?privacyStatementUri,
      'provisioningState': ?provisioningState,
      'purchasePlan': ?purchasePlan?.toMap(),
      'recommended': ?recommended?.toMap(),
      'releaseNoteUri': ?releaseNoteUri,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowUpdateImage: pulumi.decodeOptional(
        map['allowUpdateImage'],
        pulumi.decodeBool,
      ),
      architecture: pulumi.decodeOptional(
        map['architecture'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disallowed: pulumi.decodeNullableObject(
        map['disallowed'],
        DisallowedResponse.fromMap,
      ),
      endOfLifeDate: pulumi.decodeOptional(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      eula: pulumi.decodeOptional(map['eula'], pulumi.decodeString),
      features: pulumi.decodeOptional(
        map['features'],
        (value) =>
            pulumi.decodeObjectList(value, GalleryImageFeatureResponse.fromMap),
      ),
      hyperVGeneration: pulumi.decodeOptional(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifier: pulumi.decodeNullableObject(
        map['identifier'],
        GalleryImageIdentifierResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osState: pulumi.decodeOptional(map['osState'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      privacyStatementUri: pulumi.decodeOptional(
        map['privacyStatementUri'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      purchasePlan: pulumi.decodeNullableObject(
        map['purchasePlan'],
        ImagePurchasePlanResponse.fromMap,
      ),
      recommended: pulumi.decodeNullableObject(
        map['recommended'],
        RecommendedMachineConfigurationResponse.fromMap,
      ),
      releaseNoteUri: pulumi.decodeOptional(
        map['releaseNoteUri'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
