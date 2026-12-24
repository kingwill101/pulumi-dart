import 'package:pulumi/pulumi.dart' as pulumi;

/// The platform where the assessed resource resides
enum Source(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzure("Azure"),
  valueOnPremise("OnPremise"),
  valueOnPremiseSql("OnPremiseSql");

  static Source fromValue(String value) => switch (value) {
    "Azure" => .valueAzure,
    "OnPremise" => .valueOnPremise,
    "OnPremiseSql" => .valueOnPremiseSql,
    _ => throw ArgumentError('Unknown Source value: $value'),
  };
}
