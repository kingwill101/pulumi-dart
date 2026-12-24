import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The conversation medium, if unspecified will default to PHONE_CALL.
enum ConversationMedium(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mediumUnspecified("MEDIUM_UNSPECIFIED"),
  phoneCall("PHONE_CALL"),
  chat("CHAT");

  static ConversationMedium fromValue(String value) => switch (value) {
    "MEDIUM_UNSPECIFIED" => .mediumUnspecified,
    "PHONE_CALL" => .phoneCall,
    "CHAT" => .chat,
    _ => throw ArgumentError('Unknown ConversationMedium value: $value'),
  };
}
