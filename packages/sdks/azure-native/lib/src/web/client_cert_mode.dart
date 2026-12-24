import 'package:pulumi/pulumi.dart' as pulumi;

/// This composes with ClientCertEnabled setting.
/// - ClientCertEnabled: false means ClientCert is ignored.
/// - ClientCertEnabled: true and ClientCertMode: Required means ClientCert is required.
/// - ClientCertEnabled: true and ClientCertMode: Optional means ClientCert is optional or accepted.
enum ClientCertMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRequired("Required"),
  valueOptional("Optional"),
  valueOptionalInteractiveUser("OptionalInteractiveUser");

  static ClientCertMode fromValue(String value) => switch (value) {
    "Required" => .valueRequired,
    "Optional" => .valueOptional,
    "OptionalInteractiveUser" => .valueOptionalInteractiveUser,
    _ => throw ArgumentError('Unknown ClientCertMode value: $value'),
  };
}
