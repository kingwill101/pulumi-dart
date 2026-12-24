import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume protocol.
enum VolumeConfigProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protocolUnspecified("PROTOCOL_UNSPECIFIED"),
  protocolFc("PROTOCOL_FC"),
  protocolNfs("PROTOCOL_NFS");

  static VolumeConfigProtocol fromValue(String value) => switch (value) {
    "PROTOCOL_UNSPECIFIED" => .protocolUnspecified,
    "PROTOCOL_FC" => .protocolFc,
    "PROTOCOL_NFS" => .protocolNfs,
    _ => throw ArgumentError('Unknown VolumeConfigProtocol value: $value'),
  };
}
