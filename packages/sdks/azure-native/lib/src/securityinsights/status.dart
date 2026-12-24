import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the hunt.
enum Status(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNew("New"),
  valueActive("Active"),
  valueClosed("Closed"),
  valueBacklog("Backlog"),
  valueApproved("Approved");

  static Status fromValue(String value) => switch (value) {
    "New" => .valueNew,
    "Active" => .valueActive,
    "Closed" => .valueClosed,
    "Backlog" => .valueBacklog,
    "Approved" => .valueApproved,
    _ => throw ArgumentError('Unknown Status value: $value'),
  };
}
