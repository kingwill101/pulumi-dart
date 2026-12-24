import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the feature that enabled for fulfillment.
enum GoogleCloudDialogflowV2FulfillmentFeatureType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  smalltalk("SMALLTALK");

  static GoogleCloudDialogflowV2FulfillmentFeatureType fromValue(
    String value,
  ) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "SMALLTALK" => .smalltalk,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2FulfillmentFeatureType value: $value',
    ),
  };
}
