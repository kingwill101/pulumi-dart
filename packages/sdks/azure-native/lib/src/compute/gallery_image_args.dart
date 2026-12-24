// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disallowed.dart';
import 'gallery_image_feature.dart';
import 'gallery_image_identifier.dart';
import 'image_purchase_plan.dart';
import 'operating_system_state_types.dart';
import 'operating_system_types.dart';
import 'recommended_machine_configuration.dart';

/// {@template pulumi_compute_gallery_image_args_doc}
/// The set of arguments for GalleryImage.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_image_args_doc}
class const GalleryImageArgs({
  /// Optional. Must be set to true if the gallery image features are being updated.
  final pulumi.Input<bool?>? allowUpdateImage,

  /// The architecture of the image. Applicable to OS disks only.
  final pulumi.Input<dynamic>? architecture,

  /// The description of this gallery image definition resource. This property is updatable.
  final pulumi.Input<String?>? description,

  /// Describes the disallowed disk types.
  final pulumi.Input<Disallowed?>? disallowed,

  /// The end of life date of the gallery image definition. This property can be used for decommissioning purposes. This property is updatable.
  final pulumi.Input<String?>? endOfLifeDate,

  /// The Eula agreement for the gallery image definition.
  final pulumi.Input<String?>? eula,

  /// A list of gallery image features.
  final pulumi.Input<List<GalleryImageFeature>?>? features,

  /// The name of the gallery image definition to be retrieved.
  final pulumi.Input<String?>? galleryImageName,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The hypervisor generation of the Virtual Machine. Applicable to OS disks only.
  final pulumi.Input<dynamic>? hyperVGeneration,

  /// This is the gallery image definition identifier.
  required final pulumi.Input<GalleryImageIdentifier> identifier,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// This property allows the user to specify whether the virtual machines created under this image are 'Generalized' or 'Specialized'.
  required final pulumi.Input<OperatingSystemStateTypes> osState,

  /// This property allows you to specify the type of the OS that is included in the disk when creating a VM from a managed image. Possible values are: **Windows,** **Linux.**
  required final pulumi.Input<OperatingSystemTypes> osType,

  /// The privacy statement uri.
  final pulumi.Input<String?>? privacyStatementUri,

  /// Describes the gallery image definition purchase plan. This is used by marketplace images.
  final pulumi.Input<ImagePurchasePlan?>? purchasePlan,

  /// The properties describe the recommended machine configuration for this Image Definition. These properties are updatable.
  final pulumi.Input<RecommendedMachineConfiguration?>? recommended,

  /// The release note uri.
  final pulumi.Input<String?>? releaseNoteUri,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowUpdateImage': ?allowUpdateImage,
      'architecture': ?architecture,
      'description': ?description,
      'disallowed':
          ?pulumi.Input.mapOptionalInputValue<Disallowed, Map<String, dynamic>>(
            disallowed,
            (value) => value.toMap(),
          ),
      'endOfLifeDate': ?endOfLifeDate,
      'eula': ?eula,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryImageFeature>,
            List<Map<String, dynamic>>
          >(
            features,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryImageFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'galleryImageName': ?galleryImageName,
      'galleryName': galleryName,
      'hyperVGeneration': ?hyperVGeneration,
      'identifier':
          pulumi.Input.mapInputValue<
            GalleryImageIdentifier,
            Map<String, dynamic>
          >(identifier, (value) => value.toMap()),
      'location': ?location,
      'osState': pulumi.Input.mapInputValue<OperatingSystemStateTypes, String>(
        osState,
        (value) => value.wireValue,
      ),
      'osType': pulumi.Input.mapInputValue<OperatingSystemTypes, String>(
        osType,
        (value) => value.wireValue,
      ),
      'privacyStatementUri': ?privacyStatementUri,
      'purchasePlan':
          ?pulumi.Input.mapOptionalInputValue<
            ImagePurchasePlan,
            Map<String, dynamic>
          >(purchasePlan, (value) => value.toMap()),
      'recommended':
          ?pulumi.Input.mapOptionalInputValue<
            RecommendedMachineConfiguration,
            Map<String, dynamic>
          >(recommended, (value) => value.toMap()),
      'releaseNoteUri': ?releaseNoteUri,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowUpdateImage: pulumi.decodeOptionalInput(
        map['allowUpdateImage'],
        pulumi.decodeBool,
      ),
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disallowed: pulumi.decodeOptionalObjectInput(
        map['disallowed'],
        Disallowed.fromMap,
      ),
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      eula: pulumi.decodeOptionalInput(map['eula'], pulumi.decodeString),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeObjectList(value, GalleryImageFeature.fromMap),
      ),
      galleryImageName: pulumi.decodeOptionalInput(
        map['galleryImageName'],
        pulumi.decodeString,
      ),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      hyperVGeneration: pulumi.decodeOptionalInput(
        map['hyperVGeneration'],
        (value) => value,
      ),
      identifier: pulumi.decodeObjectInput(
        map['identifier'],
        GalleryImageIdentifier.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      osState: pulumi.decodeEnumInput(
        map['osState'],
        OperatingSystemStateTypes.fromValue,
      ),
      osType: pulumi.decodeEnumInput(
        map['osType'],
        OperatingSystemTypes.fromValue,
      ),
      privacyStatementUri: pulumi.decodeOptionalInput(
        map['privacyStatementUri'],
        pulumi.decodeString,
      ),
      purchasePlan: pulumi.decodeOptionalObjectInput(
        map['purchasePlan'],
        ImagePurchasePlan.fromMap,
      ),
      recommended: pulumi.decodeOptionalObjectInput(
        map['recommended'],
        RecommendedMachineConfiguration.fromMap,
      ),
      releaseNoteUri: pulumi.decodeOptionalInput(
        map['releaseNoteUri'],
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
