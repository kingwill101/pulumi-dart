import 'package:pulumi/pulumi.dart' as pulumi;

/// The role of the contact.
enum Role(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNoc("Noc"),
  valuePolicy("Policy"),
  valueTechnical("Technical"),
  valueService("Service"),
  valueEscalation("Escalation"),
  valueOther("Other");

  static Role fromValue(String value) => switch (value) {
    "Noc" => .valueNoc,
    "Policy" => .valuePolicy,
    "Technical" => .valueTechnical,
    "Service" => .valueService,
    "Escalation" => .valueEscalation,
    "Other" => .valueOther,
    _ => throw ArgumentError('Unknown Role value: $value'),
  };
}
