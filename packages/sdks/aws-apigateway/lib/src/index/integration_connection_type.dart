import 'package:pulumi/pulumi.dart' as pulumi;

enum IntegrationConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueINTERNET("INTERNET"),
  valueVPCLINK("VPC_LINK");

  static IntegrationConnectionType fromValue(String value) => switch (value) {
    "INTERNET" => .valueINTERNET,
    "VPC_LINK" => .valueVPCLINK,
    _ => throw ArgumentError('Unknown IntegrationConnectionType value: $value'),
  };
}
