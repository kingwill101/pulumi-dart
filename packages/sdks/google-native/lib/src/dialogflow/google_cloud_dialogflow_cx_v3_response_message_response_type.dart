import 'package:pulumi/pulumi.dart' as pulumi;

/// Response type.
enum GoogleCloudDialogflowCxV3ResponseMessageResponseType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  responseTypeUnspecified("RESPONSE_TYPE_UNSPECIFIED"),
  entryPrompt("ENTRY_PROMPT"),
  parameterPrompt("PARAMETER_PROMPT"),
  handlerPrompt("HANDLER_PROMPT");

  static GoogleCloudDialogflowCxV3ResponseMessageResponseType fromValue(
    String value,
  ) => switch (value) {
    "RESPONSE_TYPE_UNSPECIFIED" => .responseTypeUnspecified,
    "ENTRY_PROMPT" => .entryPrompt,
    "PARAMETER_PROMPT" => .parameterPrompt,
    "HANDLER_PROMPT" => .handlerPrompt,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3ResponseMessageResponseType value: $value',
    ),
  };
}
