import 'package:pulumi/pulumi.dart' as pulumi;

/// The persistent confidentiality encryption scope.
enum RosettaNetPipConfidentialityScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNone("None"),
  valuePayload("Payload"),
  valuePayloadContainer("PayloadContainer");

  static RosettaNetPipConfidentialityScope fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .valueNotSpecified,
        "None" => .valueNone,
        "Payload" => .valuePayload,
        "PayloadContainer" => .valuePayloadContainer,
        _ => throw ArgumentError(
          'Unknown RosettaNetPipConfidentialityScope value: $value',
        ),
      };
}
