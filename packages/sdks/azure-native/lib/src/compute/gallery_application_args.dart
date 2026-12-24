// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_application_custom_action.dart';
import 'operating_system_types.dart';

/// {@template pulumi_compute_gallery_application_args_doc}
/// The set of arguments for GalleryApplication.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_application_args_doc}
class const GalleryApplicationArgs({
  /// A list of custom actions that can be performed with all of the Gallery Application Versions within this Gallery Application.
  final pulumi.Input<List<GalleryApplicationCustomAction>?>? customActions,

  /// The description of this gallery Application Definition resource. This property is updatable.
  final pulumi.Input<String?>? description,

  /// The end of life date of the gallery Application Definition. This property can be used for decommissioning purposes. This property is updatable.
  final pulumi.Input<String?>? endOfLifeDate,

  /// The Eula agreement for the gallery Application Definition.
  final pulumi.Input<String?>? eula,

  /// The name of the gallery Application Definition to be retrieved.
  final pulumi.Input<String?>? galleryApplicationName,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The privacy statement uri.
  final pulumi.Input<String?>? privacyStatementUri,

  /// The release note uri.
  final pulumi.Input<String?>? releaseNoteUri,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// This property allows you to specify the supported type of the OS that application is built for. Possible values are: **Windows,** **Linux.**
  required final pulumi.Input<OperatingSystemTypes> supportedOSType,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryApplicationCustomAction>,
            List<Map<String, dynamic>>
          >(
            customActions,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryApplicationCustomAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'endOfLifeDate': ?endOfLifeDate,
      'eula': ?eula,
      'galleryApplicationName': ?galleryApplicationName,
      'galleryName': galleryName,
      'location': ?location,
      'privacyStatementUri': ?privacyStatementUri,
      'releaseNoteUri': ?releaseNoteUri,
      'resourceGroupName': resourceGroupName,
      'supportedOSType':
          pulumi.Input.mapInputValue<OperatingSystemTypes, String>(
            supportedOSType,
            (value) => value.wireValue,
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customActions: pulumi.decodeOptionalInput(
        map['customActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryApplicationCustomAction.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      eula: pulumi.decodeOptionalInput(map['eula'], pulumi.decodeString),
      galleryApplicationName: pulumi.decodeOptionalInput(
        map['galleryApplicationName'],
        pulumi.decodeString,
      ),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privacyStatementUri: pulumi.decodeOptionalInput(
        map['privacyStatementUri'],
        pulumi.decodeString,
      ),
      releaseNoteUri: pulumi.decodeOptionalInput(
        map['releaseNoteUri'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      supportedOSType: pulumi.decodeEnumInput(
        map['supportedOSType'],
        OperatingSystemTypes.fromValue,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
