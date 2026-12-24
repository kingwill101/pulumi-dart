import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol types for elastic volume
enum ElasticProtocolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nFSv3("NFSv3"),
  nFSv4("NFSv4"),
  sMB("SMB");

  static ElasticProtocolType fromValue(String value) => switch (value) {
    "NFSv3" => .nFSv3,
    "NFSv4" => .nFSv4,
    "SMB" => .sMB,
    _ => throw ArgumentError('Unknown ElasticProtocolType value: $value'),
  };
}
