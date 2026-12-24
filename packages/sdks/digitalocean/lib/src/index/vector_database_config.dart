// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VectorDatabaseConfig({
  /// The default vector quantization method applied to new collections.
  final pulumi.Input<String?>? defaultQuantization,

  /// Whether Weaviate's auto-schema feature is enabled.
  final pulumi.Input<bool?>? enableAutoSchema,

  /// The Weaviate engine version used by the vector database.
  final pulumi.Input<String?>? weaviateVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultQuantization': ?defaultQuantization,
      'enableAutoSchema': ?enableAutoSchema,
      'weaviateVersion': ?weaviateVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultQuantization: pulumi.decodeOptionalInput(
        map['defaultQuantization'],
        pulumi.decodeString,
      ),
      enableAutoSchema: pulumi.decodeOptionalInput(
        map['enableAutoSchema'],
        pulumi.decodeBool,
      ),
      weaviateVersion: pulumi.decodeOptionalInput(
        map['weaviateVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
