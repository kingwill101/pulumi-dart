import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP Filter Action
enum IPAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccept("Accept"),
  valueReject("Reject");

  static IPAction fromValue(String value) => switch (value) {
    "Accept" => .valueAccept,
    "Reject" => .valueReject,
    _ => throw ArgumentError('Unknown IPAction value: $value'),
  };
}
