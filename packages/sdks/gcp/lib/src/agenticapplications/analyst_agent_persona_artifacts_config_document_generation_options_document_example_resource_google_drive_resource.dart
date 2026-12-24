// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExampleResourceGoogleDriveResource({
  /// If non-empty, only files with these extensions are included when
  /// expanding the resource.  If empty, all files are included.
  final pulumi.Input<List<String>?>? fileExtensionRestrictions,

  /// Points to a drive file to use. May refer to workspace files or folders
  /// as well.  If folder is specifically, all files in the folder
  /// (recursively) are used.
  ///
  /// Expected Format:
  /// files/{file_id}
  final pulumi.Input<String?>? fileReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileExtensionRestrictions': ?fileExtensionRestrictions,
      'fileReference': ?fileReference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileExtensionRestrictions: pulumi.decodeOptionalInput(
        map['fileExtensionRestrictions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileReference: pulumi.decodeOptionalInput(
        map['fileReference'],
        pulumi.decodeString,
      ),
    );
  }
}
