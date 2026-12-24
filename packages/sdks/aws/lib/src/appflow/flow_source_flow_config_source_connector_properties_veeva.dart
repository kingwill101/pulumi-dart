// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowSourceFlowConfigSourceConnectorPropertiesVeeva({
  /// Document type specified in the Veeva document extract flow.
  final pulumi.Input<String?>? documentType,

  /// Whether to include all versions of files in the Veeva document extract flow.
  final pulumi.Input<bool?>? includeAllVersions,

  /// Whether to include file renditions in the Veeva document extract flow.
  final pulumi.Input<bool?>? includeRenditions,

  /// Whether to include source files in the Veeva document extract flow.
  final pulumi.Input<bool?>? includeSourceFiles,
  required final pulumi.Input<String> object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentType': ?documentType,
      'includeAllVersions': ?includeAllVersions,
      'includeRenditions': ?includeRenditions,
      'includeSourceFiles': ?includeSourceFiles,
      'object': object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentType: pulumi.decodeOptionalInput(
        map['documentType'],
        pulumi.decodeString,
      ),
      includeAllVersions: pulumi.decodeOptionalInput(
        map['includeAllVersions'],
        pulumi.decodeBool,
      ),
      includeRenditions: pulumi.decodeOptionalInput(
        map['includeRenditions'],
        pulumi.decodeBool,
      ),
      includeSourceFiles: pulumi.decodeOptionalInput(
        map['includeSourceFiles'],
        pulumi.decodeBool,
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
    );
  }
}
