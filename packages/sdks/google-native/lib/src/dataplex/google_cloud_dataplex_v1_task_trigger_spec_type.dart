import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. Trigger type of the user-specified Task.
enum GoogleCloudDataplexV1TaskTriggerSpecType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  onDemand("ON_DEMAND"),
  recurring("RECURRING");

  static GoogleCloudDataplexV1TaskTriggerSpecType fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "ON_DEMAND" => .onDemand,
        "RECURRING" => .recurring,
        _ => throw ArgumentError(
          'Unknown GoogleCloudDataplexV1TaskTriggerSpecType value: $value',
        ),
      };
}
