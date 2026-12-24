import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the Conversation.
enum ConversationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  inProgress("IN_PROGRESS"),
  completed("COMPLETED");

  static ConversationState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "IN_PROGRESS" => .inProgress,
    "COMPLETED" => .completed,
    _ => throw ArgumentError('Unknown ConversationState value: $value'),
  };
}
