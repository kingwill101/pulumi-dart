import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the endpoint for the dead letter destination
enum DeadLetterEndPointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStorageBlob("StorageBlob");

  static DeadLetterEndPointType fromValue(String value) => switch (value) {
    "StorageBlob" => .valueStorageBlob,
    _ => throw ArgumentError('Unknown DeadLetterEndPointType value: $value'),
  };
}
