import 'package:pulumi/pulumi.dart' as pulumi;

/// Dataset reference type.
enum DatasetReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  datasetReference("DatasetReference");

  static DatasetReferenceType fromValue(String value) => switch (value) {
    "DatasetReference" => .datasetReference,
    _ => throw ArgumentError('Unknown DatasetReferenceType value: $value'),
  };
}
