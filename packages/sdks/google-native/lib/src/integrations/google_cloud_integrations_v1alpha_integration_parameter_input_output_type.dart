import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the input/output type for the parameter.
enum GoogleCloudIntegrationsV1alphaIntegrationParameterInputOutputType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  inOutTypeUnspecified("IN_OUT_TYPE_UNSPECIFIED"),
  in_("IN"),
  out("OUT"),
  inOut("IN_OUT");

  static GoogleCloudIntegrationsV1alphaIntegrationParameterInputOutputType
  fromValue(String value) => switch (value) {
    "IN_OUT_TYPE_UNSPECIFIED" => .inOutTypeUnspecified,
    "IN" => .in_,
    "OUT" => .out,
    "IN_OUT" => .inOut,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaIntegrationParameterInputOutputType value: $value',
    ),
  };
}
