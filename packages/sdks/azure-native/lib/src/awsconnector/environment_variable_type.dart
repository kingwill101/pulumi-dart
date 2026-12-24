import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum EnvironmentVariableType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pARAMETERSTORE("PARAMETER_STORE"),
  pLAINTEXT("PLAINTEXT"),
  sECRETSMANAGER("SECRETS_MANAGER");

  static EnvironmentVariableType fromValue(String value) => switch (value) {
    "PARAMETER_STORE" => .pARAMETERSTORE,
    "PLAINTEXT" => .pLAINTEXT,
    "SECRETS_MANAGER" => .sECRETSMANAGER,
    _ => throw ArgumentError('Unknown EnvironmentVariableType value: $value'),
  };
}
