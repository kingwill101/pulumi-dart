import 'package:pulumi/pulumi.dart' as pulumi;

/// Account state. Specifies whether the user is active or not. Blocked users are unable to sign into the developer portal or call any APIs of subscribed products. Default state is Active.
enum UserState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActive("active"),
  valueBlocked("blocked"),
  valuePending("pending"),
  valueDeleted("deleted");

  static UserState fromValue(String value) => switch (value) {
    "active" => .valueActive,
    "blocked" => .valueBlocked,
    "pending" => .valuePending,
    "deleted" => .valueDeleted,
    _ => throw ArgumentError('Unknown UserState value: $value'),
  };
}
