import 'package:pulumi/pulumi.dart' as pulumi;

/// Governance option for this service (Allow, Deny, ExceptionOnly, or NotApplicable).
enum Option(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny"),
  valueExceptionOnly("ExceptionOnly"),
  valueNotApplicable("NotApplicable");

  static Option fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    "ExceptionOnly" => .valueExceptionOnly,
    "NotApplicable" => .valueNotApplicable,
    _ => throw ArgumentError('Unknown Option value: $value'),
  };
}
