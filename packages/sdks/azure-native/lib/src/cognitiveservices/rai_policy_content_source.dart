import 'package:pulumi/pulumi.dart' as pulumi;

/// Content source to apply the Content Filters.
enum RaiPolicyContentSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  prompt("Prompt"),
  completion("Completion"),
  preToolCall("PreToolCall"),
  postToolCall("PostToolCall"),
  preRun("PreRun"),
  postRun("PostRun");

  static RaiPolicyContentSource fromValue(String value) => switch (value) {
    "Prompt" => .prompt,
    "Completion" => .completion,
    "PreToolCall" => .preToolCall,
    "PostToolCall" => .postToolCall,
    "PreRun" => .preRun,
    "PostRun" => .postRun,
    _ => throw ArgumentError('Unknown RaiPolicyContentSource value: $value'),
  };
}
