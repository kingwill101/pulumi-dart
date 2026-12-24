import 'package:pulumi/pulumi.dart' as pulumi;

/// HostPool type for desktop.
enum HostPoolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePersonal("Personal"),
  valuePooled("Pooled"),
  valueBYODesktop("BYODesktop");

  static HostPoolType fromValue(String value) => switch (value) {
    "Personal" => .valuePersonal,
    "Pooled" => .valuePooled,
    "BYODesktop" => .valueBYODesktop,
    _ => throw ArgumentError('Unknown HostPoolType value: $value'),
  };
}
