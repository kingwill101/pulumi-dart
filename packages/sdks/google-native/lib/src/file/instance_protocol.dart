import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The protocol indicates the access protocol for all shares in the instance. This field is immutable and it cannot be changed after the instance has been created. Default value: `NFS_V3`.
enum InstanceProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fileProtocolUnspecified("FILE_PROTOCOL_UNSPECIFIED"),
  nfsV3("NFS_V3"),
  nfsV41("NFS_V4_1");

  static InstanceProtocol fromValue(String value) => switch (value) {
    "FILE_PROTOCOL_UNSPECIFIED" => .fileProtocolUnspecified,
    "NFS_V3" => .nfsV3,
    "NFS_V4_1" => .nfsV41,
    _ => throw ArgumentError('Unknown InstanceProtocol value: $value'),
  };
}
