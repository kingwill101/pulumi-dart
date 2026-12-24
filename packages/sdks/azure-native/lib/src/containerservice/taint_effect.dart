import 'package:pulumi/pulumi.dart' as pulumi;

/// Effect indicates the taint effect to match. Empty means match all taint effects. When specified, only allowed value is NoSchedule.
enum TaintEffect(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noSchedule("NoSchedule");

  static TaintEffect fromValue(String value) => switch (value) {
    "NoSchedule" => .noSchedule,
    _ => throw ArgumentError('Unknown TaintEffect value: $value'),
  };
}
