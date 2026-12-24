// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceGoogleCloudStorageResource({
  /// If non-empty, only files with these extensions are included when
  /// expanding the resource.  If empty, all files are included.
  final pulumi.Input<List<String>?>? fileExtensionRestrictions,

  /// The Google Cloud Storage object or folder.
  ///
  /// Format: /
  /// or: //
  ///
  /// Note that to refer to a folder, it _must_ end in a slash.
  required final pulumi.Input<String> googleCloudStorageObject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileExtensionRestrictions': ?fileExtensionRestrictions,
      'googleCloudStorageObject': googleCloudStorageObject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileExtensionRestrictions: pulumi.decodeOptionalInput(
        map['fileExtensionRestrictions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      googleCloudStorageObject: pulumi.decodeInput(
        map['googleCloudStorageObject'],
        pulumi.decodeString,
      ),
    );
  }
}
