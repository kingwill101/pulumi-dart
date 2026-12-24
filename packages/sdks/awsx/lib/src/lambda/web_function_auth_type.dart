import 'package:pulumi/pulumi.dart' as pulumi;

enum WebFunctionAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iAM("IamAuth"),
  aPPLICATIONMANAGED("ApplicationManaged");

  static WebFunctionAuthType fromValue(String value) => switch (value) {
    "IamAuth" => .iAM,
    "ApplicationManaged" => .aPPLICATIONMANAGED,
    _ => throw ArgumentError('Unknown WebFunctionAuthType value: $value'),
  };
}
