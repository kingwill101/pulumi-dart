import 'package:pulumi/pulumi.dart' as pulumi;

/// The Listing API to use for discovering objects. When not specified, Transfer Service will attempt to determine the right API to use.
enum S3CompatibleMetadataListApi(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  listApiUnspecified("LIST_API_UNSPECIFIED"),
  listObjectsV2("LIST_OBJECTS_V2"),
  listObjects("LIST_OBJECTS");

  static S3CompatibleMetadataListApi fromValue(String value) => switch (value) {
    "LIST_API_UNSPECIFIED" => .listApiUnspecified,
    "LIST_OBJECTS_V2" => .listObjectsV2,
    "LIST_OBJECTS" => .listObjects,
    _ => throw ArgumentError(
      'Unknown S3CompatibleMetadataListApi value: $value',
    ),
  };
}
