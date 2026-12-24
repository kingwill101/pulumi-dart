import 'package:pulumi/pulumi.dart' as pulumi;

/// Replica commit mode in availability group.
enum Commit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  synchronousCommit("Synchronous_Commit"),
  asynchronousCommit("Asynchronous_Commit");

  static Commit fromValue(String value) => switch (value) {
    "Synchronous_Commit" => .synchronousCommit,
    "Asynchronous_Commit" => .asynchronousCommit,
    _ => throw ArgumentError('Unknown Commit value: $value'),
  };
}
