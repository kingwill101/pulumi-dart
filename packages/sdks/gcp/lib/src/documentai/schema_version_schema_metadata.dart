// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SchemaVersionSchemaMetadata({
  /// If true, on a given page, there can be multiple `document` annotations covering it.
  final pulumi.Input<bool?>? documentAllowMultipleLabels,

  /// If true, a `document` entity type can be applied to subdocument (splitting). Otherwise, it can only be applied to the entire document (classification).
  final pulumi.Input<bool?>? documentSplitter,

  /// If set, all the nested entities must be prefixed with the parents.
  final pulumi.Input<bool?>? prefixedNamingOnProperties,

  /// If set, this will skip the naming format validation in the schema. So the string values in `DocumentSchema.EntityType.name` and `DocumentSchema.EntityType.Property.name` will not be checked.
  final pulumi.Input<bool?>? skipNamingValidation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentAllowMultipleLabels': ?documentAllowMultipleLabels,
      'documentSplitter': ?documentSplitter,
      'prefixedNamingOnProperties': ?prefixedNamingOnProperties,
      'skipNamingValidation': ?skipNamingValidation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentAllowMultipleLabels: pulumi.decodeOptionalInput(
        map['documentAllowMultipleLabels'],
        pulumi.decodeBool,
      ),
      documentSplitter: pulumi.decodeOptionalInput(
        map['documentSplitter'],
        pulumi.decodeBool,
      ),
      prefixedNamingOnProperties: pulumi.decodeOptionalInput(
        map['prefixedNamingOnProperties'],
        pulumi.decodeBool,
      ),
      skipNamingValidation: pulumi.decodeOptionalInput(
        map['skipNamingValidation'],
        pulumi.decodeBool,
      ),
    );
  }
}
