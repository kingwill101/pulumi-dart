import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the install script.
enum InstallScriptType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  remoteAzureBlob("RemoteAzureBlob"),
  platformStorage("PlatformStorage");

  static InstallScriptType fromValue(String value) => switch (value) {
    "RemoteAzureBlob" => .remoteAzureBlob,
    "PlatformStorage" => .platformStorage,
    _ => throw ArgumentError('Unknown InstallScriptType value: $value'),
  };
}
