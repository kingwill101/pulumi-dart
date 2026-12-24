import 'package:pulumi/pulumi.dart' as pulumi;

/// Set of supported protocol types, which include NFSv3, NFSv4 and SMB protocol
enum ProtocolTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nFSv3("NFSv3"),
  nFSv4("NFSv4"),
  sMB("SMB");

  static ProtocolTypes fromValue(String value) => switch (value) {
    "NFSv3" => .nFSv3,
    "NFSv4" => .nFSv4,
    "SMB" => .sMB,
    _ => throw ArgumentError('Unknown ProtocolTypes value: $value'),
  };
}
