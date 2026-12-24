import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum CapacityReservationPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("none"),
  open("open");

  static CapacityReservationPreference fromValue(String value) =>
      switch (value) {
        "none" => .none,
        "open" => .open,
        _ => throw ArgumentError(
          'Unknown CapacityReservationPreference value: $value',
        ),
      };
}
