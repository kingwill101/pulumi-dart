import 'package:pulumi/pulumi.dart' as pulumi;

/// Content source to apply the Content Filters.
enum RaiPolicyContentSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrompt("Prompt"),
  valueCompletion("Completion");

  static RaiPolicyContentSource fromValue(String value) => switch (value) {
    "Prompt" => .valuePrompt,
    "Completion" => .valueCompletion,
    _ => throw ArgumentError('Unknown RaiPolicyContentSource value: $value'),
  };
}
