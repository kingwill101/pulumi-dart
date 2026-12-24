import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of SASL authentication. Can be PLAIN, SCRAM-SHA-256, or SCRAM-SHA-512.
enum DataflowEndpointAuthenticationSaslType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  plain("Plain"),
  scramSha256("ScramSha256"),
  scramSha512("ScramSha512");

  static DataflowEndpointAuthenticationSaslType fromValue(String value) =>
      switch (value) {
        "Plain" => .plain,
        "ScramSha256" => .scramSha256,
        "ScramSha512" => .scramSha512,
        _ => throw ArgumentError(
          'Unknown DataflowEndpointAuthenticationSaslType value: $value',
        ),
      };
}
