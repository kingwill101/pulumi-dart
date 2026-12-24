import 'package:pulumi/pulumi.dart' as pulumi;

enum SourceTriggerEvent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCommit("commit"),
  valuePullrequest("pullrequest");

  static SourceTriggerEvent fromValue(String value) => switch (value) {
    "commit" => .valueCommit,
    "pullrequest" => .valuePullrequest,
    _ => throw ArgumentError('Unknown SourceTriggerEvent value: $value'),
  };
}
