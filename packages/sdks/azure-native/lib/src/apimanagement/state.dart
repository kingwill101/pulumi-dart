import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the issue.
enum State(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProposed("proposed"),
  valueOpen("open"),
  valueRemoved("removed"),
  valueResolved("resolved"),
  valueClosed("closed");

  static State fromValue(String value) => switch (value) {
    "proposed" => .valueProposed,
    "open" => .valueOpen,
    "removed" => .valueRemoved,
    "resolved" => .valueResolved,
    "closed" => .valueClosed,
    _ => throw ArgumentError('Unknown State value: $value'),
  };
}
