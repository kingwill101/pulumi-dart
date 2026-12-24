// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_gallery_application_gallery_application_args_doc}
/// The set of arguments for GalleryApplication.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_application_gallery_application_args_doc}
class const GalleryApplicationArgs({
  /// A description of the Gallery Application.
  final pulumi.Input<String?>? description,

  /// The end of life date in RFC3339 format of the Gallery Application.
  final pulumi.Input<String?>? endOfLifeDate,

  /// The End User Licence Agreement of the Gallery Application.
  final pulumi.Input<String?>? eula,

  /// The ID of the Shared Image Gallery. Changing this forces a new resource to be created.
  required final pulumi.Input<String> galleryId,

  /// The Azure Region where the Gallery Application exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Gallery Application. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The URI containing the Privacy Statement associated with the Gallery Application.
  final pulumi.Input<String?>? privacyStatementUri,

  /// The URI containing the Release Notes associated with the Gallery Application.
  final pulumi.Input<String?>? releaseNoteUri,

  /// The type of the Operating System supported for the Gallery Application. Possible values are `Linux` and `Windows`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> supportedOsType,

  /// A mapping of tags to assign to the Gallery Application.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'endOfLifeDate': ?endOfLifeDate,
      'eula': ?eula,
      'galleryId': galleryId,
      'location': ?location,
      'name': ?name,
      'privacyStatementUri': ?privacyStatementUri,
      'releaseNoteUri': ?releaseNoteUri,
      'supportedOsType': supportedOsType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      eula: pulumi.decodeOptionalInput(map['eula'], pulumi.decodeString),
      galleryId: pulumi.decodeInput(map['galleryId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privacyStatementUri: pulumi.decodeOptionalInput(
        map['privacyStatementUri'],
        pulumi.decodeString,
      ),
      releaseNoteUri: pulumi.decodeOptionalInput(
        map['releaseNoteUri'],
        pulumi.decodeString,
      ),
      supportedOsType: pulumi.decodeInput(
        map['supportedOsType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
