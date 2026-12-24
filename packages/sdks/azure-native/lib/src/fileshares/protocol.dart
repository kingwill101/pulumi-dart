import 'package:pulumi/pulumi.dart' as pulumi;

/// The file sharing protocol for this file share.
enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nFS("NFS");

  static Protocol fromValue(String value) => switch (value) {
    "NFS" => .nFS,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}
