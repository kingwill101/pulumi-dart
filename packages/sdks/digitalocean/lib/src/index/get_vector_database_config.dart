// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVectorDatabaseConfig({
  /// The default vector quantization method applied to new collections.
  required final pulumi.Input<String> defaultQuantization,

  /// Whether Weaviate's auto-schema feature is enabled.
  required final pulumi.Input<bool> enableAutoSchema,

  /// The Weaviate engine version used by the vector database.
  required final pulumi.Input<String> weaviateVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultQuantization': defaultQuantization,
      'enableAutoSchema': enableAutoSchema,
      'weaviateVersion': weaviateVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultQuantization: pulumi.decodeInput(
        map['defaultQuantization'],
        pulumi.decodeString,
      ),
      enableAutoSchema: pulumi.decodeInput(
        map['enableAutoSchema'],
        pulumi.decodeBool,
      ),
      weaviateVersion: pulumi.decodeInput(
        map['weaviateVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
