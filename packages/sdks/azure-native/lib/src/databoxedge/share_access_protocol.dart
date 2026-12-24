import 'package:pulumi/pulumi.dart' as pulumi;

/// Access protocol to be used by the share.
enum ShareAccessProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSMB("SMB"),
  valueNFS("NFS");

  static ShareAccessProtocol fromValue(String value) => switch (value) {
    "SMB" => .valueSMB,
    "NFS" => .valueNFS,
    _ => throw ArgumentError('Unknown ShareAccessProtocol value: $value'),
  };
}
