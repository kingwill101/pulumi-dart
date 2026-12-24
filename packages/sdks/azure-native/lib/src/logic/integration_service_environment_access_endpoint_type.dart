import 'package:pulumi/pulumi.dart' as pulumi;

/// The access endpoint type.
enum IntegrationServiceEnvironmentAccessEndpointType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueExternal("External"),
  valueInternal("Internal");

  static IntegrationServiceEnvironmentAccessEndpointType fromValue(
    String value,
  ) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "External" => .valueExternal,
    "Internal" => .valueInternal,
    _ => throw ArgumentError(
      'Unknown IntegrationServiceEnvironmentAccessEndpointType value: $value',
    ),
  };
}
