// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolFileSearchTool({
  /// Optional. The type of the corpus. Default is FULLY_MANAGED.
  /// Possible values:
  /// CORPUS_TYPE_UNSPECIFIED
  /// USER_OWNED
  /// FULLY_MANAGED
  /// Possible values are: `CORPUS_TYPE_UNSPECIFIED`, `USER_OWNED`, `FULLY_MANAGED`.
  final pulumi.Input<String?>? corpusType,

  /// Optional. The tool description.
  final pulumi.Input<String?>? description,

  /// Optional. The corpus where files are stored.
  /// Format: projects/{project}/locations/{location}/ragCorpora/{rag_corpus}
  final pulumi.Input<String?>? fileCorpus,

  /// Required. The tool name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corpusType': ?corpusType,
      'description': ?description,
      'fileCorpus': ?fileCorpus,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corpusType: pulumi.decodeOptionalInput(
        map['corpusType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fileCorpus: pulumi.decodeOptionalInput(
        map['fileCorpus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
