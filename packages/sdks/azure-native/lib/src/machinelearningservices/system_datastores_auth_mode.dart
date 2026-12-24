import 'package:pulumi/pulumi.dart' as pulumi;

/// The auth mode used for accessing the system datastores of the workspace.
enum SystemDatastoresAuthMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accessKey("AccessKey"),
  identity("Identity"),
  userDelegationSAS("UserDelegationSAS");

  static SystemDatastoresAuthMode fromValue(String value) => switch (value) {
    "AccessKey" => .accessKey,
    "Identity" => .identity,
    "UserDelegationSAS" => .userDelegationSAS,
    _ => throw ArgumentError('Unknown SystemDatastoresAuthMode value: $value'),
  };
}
