import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of reservation from which this instance can consume resources: ANY_RESERVATION (default), SPECIFIC_RESERVATION, or NO_RESERVATION. See Consuming reserved instances for examples.
enum ReservationAffinityConsumeReservationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anyReservation("ANY_RESERVATION"),
  noReservation("NO_RESERVATION"),
  specificReservation("SPECIFIC_RESERVATION"),
  specificThenAnyReservation("SPECIFIC_THEN_ANY_RESERVATION"),
  specificThenNoReservation("SPECIFIC_THEN_NO_RESERVATION"),
  unspecified("UNSPECIFIED");

  static ReservationAffinityConsumeReservationType fromValue(String value) =>
      switch (value) {
        "ANY_RESERVATION" => .anyReservation,
        "NO_RESERVATION" => .noReservation,
        "SPECIFIC_RESERVATION" => .specificReservation,
        "SPECIFIC_THEN_ANY_RESERVATION" => .specificThenAnyReservation,
        "SPECIFIC_THEN_NO_RESERVATION" => .specificThenNoReservation,
        "UNSPECIFIED" => .unspecified,
        _ => throw ArgumentError(
          'Unknown ReservationAffinityConsumeReservationType value: $value',
        ),
      };
}
