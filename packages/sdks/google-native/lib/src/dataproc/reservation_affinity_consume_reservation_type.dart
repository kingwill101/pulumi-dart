import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of reservation to consume
enum ReservationAffinityConsumeReservationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  noReservation("NO_RESERVATION"),
  anyReservation("ANY_RESERVATION"),
  specificReservation("SPECIFIC_RESERVATION");

  static ReservationAffinityConsumeReservationType fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "NO_RESERVATION" => .noReservation,
        "ANY_RESERVATION" => .anyReservation,
        "SPECIFIC_RESERVATION" => .specificReservation,
        _ => throw ArgumentError(
          'Unknown ReservationAffinityConsumeReservationType value: $value',
        ),
      };
}
