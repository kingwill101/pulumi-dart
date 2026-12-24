import 'package:pulumi/pulumi.dart' as pulumi;

/// Operation sub type of OS Provisioning
enum OSOperationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  provision("Provision"),
  update("Update"),
  reImage("ReImage");

  static OSOperationType fromValue(String value) => switch (value) {
    "Provision" => .provision,
    "Update" => .update,
    "ReImage" => .reImage,
    _ => throw ArgumentError('Unknown OSOperationType value: $value'),
  };
}
