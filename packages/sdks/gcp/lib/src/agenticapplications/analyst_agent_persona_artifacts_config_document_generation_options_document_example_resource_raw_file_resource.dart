// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExampleResourceRawFileResource({
  /// The raw file content.
  required final pulumi.Input<String> fileContent,

  /// The title of the file.
  required final pulumi.Input<String> fileTitle,

  /// The mime type of the file.
  required final pulumi.Input<String> mimeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileContent': fileContent,
      'fileTitle': fileTitle,
      'mimeType': mimeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileContent: pulumi.decodeInput(map['fileContent'], pulumi.decodeString),
      fileTitle: pulumi.decodeInput(map['fileTitle'], pulumi.decodeString),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
    );
  }
}
