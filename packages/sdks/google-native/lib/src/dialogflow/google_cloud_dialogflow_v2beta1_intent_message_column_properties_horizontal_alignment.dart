import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Defines text alignment for all cells in this column.
enum GoogleCloudDialogflowV2beta1IntentMessageColumnPropertiesHorizontalAlignment(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  horizontalAlignmentUnspecified("HORIZONTAL_ALIGNMENT_UNSPECIFIED"),
  leading("LEADING"),
  center("CENTER"),
  trailing("TRAILING");

  static GoogleCloudDialogflowV2beta1IntentMessageColumnPropertiesHorizontalAlignment
  fromValue(String value) => switch (value) {
    "HORIZONTAL_ALIGNMENT_UNSPECIFIED" => .horizontalAlignmentUnspecified,
    "LEADING" => .leading,
    "CENTER" => .center,
    "TRAILING" => .trailing,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessageColumnPropertiesHorizontalAlignment value: $value',
    ),
  };
}
