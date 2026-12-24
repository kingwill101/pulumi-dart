import 'package:pulumi/pulumi.dart' as pulumi;

/// Option specified by customer under high availability section of goal template
enum RequirementSelected(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notRequired("NotRequired"),
  required("Required");

  static RequirementSelected fromValue(String value) => switch (value) {
    "NotRequired" => .notRequired,
    "Required" => .required,
    _ => throw ArgumentError('Unknown RequirementSelected value: $value'),
  };
}
