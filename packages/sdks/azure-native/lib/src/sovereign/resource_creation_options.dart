import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameter used to deploy a log analytics workspace: Select 'Yes' to enable deployment, 'No' to skip it, or 'Existing' to reuse an existing log analytics workspace.
enum ResourceCreationOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  yes("Yes"),
  no("No"),
  useExisting("UseExisting");

  static ResourceCreationOptions fromValue(String value) => switch (value) {
    "Yes" => .yes,
    "No" => .no,
    "UseExisting" => .useExisting,
    _ => throw ArgumentError('Unknown ResourceCreationOptions value: $value'),
  };
}
