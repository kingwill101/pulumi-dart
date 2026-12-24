import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of JIT schedule.
enum JitSchedulingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueOnce("Once"),
  valueRecurring("Recurring");

  static JitSchedulingType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Once" => .valueOnce,
    "Recurring" => .valueRecurring,
    _ => throw ArgumentError('Unknown JitSchedulingType value: $value'),
  };
}
