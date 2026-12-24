import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication protocol that is used for the file share. Can only be specified when creating a share.
enum EnabledProtocols(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSMB("SMB"),
  valueNFS("NFS");

  static EnabledProtocols fromValue(String value) => switch (value) {
    "SMB" => .valueSMB,
    "NFS" => .valueNFS,
    _ => throw ArgumentError('Unknown EnabledProtocols value: $value'),
  };
}
