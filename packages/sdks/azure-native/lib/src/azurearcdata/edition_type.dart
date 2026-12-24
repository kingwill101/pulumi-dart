import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server edition.
enum EditionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEvaluation("Evaluation"),
  valueEnterprise("Enterprise"),
  valueStandard("Standard"),
  valueWeb("Web"),
  valueDeveloper("Developer"),
  valueExpress("Express"),
  valueBusinessIntelligence("Business Intelligence");

  static EditionType fromValue(String value) => switch (value) {
    "Evaluation" => .valueEvaluation,
    "Enterprise" => .valueEnterprise,
    "Standard" => .valueStandard,
    "Web" => .valueWeb,
    "Developer" => .valueDeveloper,
    "Express" => .valueExpress,
    "Business Intelligence" => .valueBusinessIntelligence,
    _ => throw ArgumentError('Unknown EditionType value: $value'),
  };
}
