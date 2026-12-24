import 'package:pulumi/pulumi.dart' as pulumi;

/// If the encrypted VNet allows VM that does not support encryption. This field is for future support, AllowUnencrypted is the only supported value at general availability.
enum VirtualNetworkEncryptionEnforcement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDropUnencrypted("DropUnencrypted"),
  valueAllowUnencrypted("AllowUnencrypted");

  static VirtualNetworkEncryptionEnforcement fromValue(String value) =>
      switch (value) {
        "DropUnencrypted" => .valueDropUnencrypted,
        "AllowUnencrypted" => .valueAllowUnencrypted,
        _ => throw ArgumentError(
          'Unknown VirtualNetworkEncryptionEnforcement value: $value',
        ),
      };
}
