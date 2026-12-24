import 'package:pulumi/pulumi.dart' as pulumi;

/// Access mode on the association.
enum AssociationAccessMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLearning("Learning"),
  valueEnforced("Enforced"),
  valueAudit("Audit");

  static AssociationAccessMode fromValue(String value) => switch (value) {
    "Learning" => .valueLearning,
    "Enforced" => .valueEnforced,
    "Audit" => .valueAudit,
    _ => throw ArgumentError('Unknown AssociationAccessMode value: $value'),
  };
}
