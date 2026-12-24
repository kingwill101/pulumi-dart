import 'package:pulumi/pulumi.dart' as pulumi;

/// Enclave Endpoint Protocol Enum
enum EnclaveEndpointProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aNY("ANY"),
  tCP("TCP"),
  uDP("UDP"),
  iCMP("ICMP"),
  eSP("ESP"),
  aH("AH");

  static EnclaveEndpointProtocol fromValue(String value) => switch (value) {
    "ANY" => .aNY,
    "TCP" => .tCP,
    "UDP" => .uDP,
    "ICMP" => .iCMP,
    "ESP" => .eSP,
    "AH" => .aH,
    _ => throw ArgumentError('Unknown EnclaveEndpointProtocol value: $value'),
  };
}
