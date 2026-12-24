import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the Conversation.
enum ConversationStateDiscoveryengineV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  inProgress("IN_PROGRESS"),
  completed("COMPLETED");

  static ConversationStateDiscoveryengineV1beta fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "IN_PROGRESS" => .inProgress,
        "COMPLETED" => .completed,
        _ => throw ArgumentError(
          'Unknown ConversationStateDiscoveryengineV1beta value: $value',
        ),
      };
}
