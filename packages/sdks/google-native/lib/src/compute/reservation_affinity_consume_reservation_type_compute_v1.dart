import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of reservation from which this instance can consume resources: ANY_RESERVATION (default), SPECIFIC_RESERVATION, or NO_RESERVATION. See Consuming reserved instances for examples.
enum ReservationAffinityConsumeReservationTypeComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  anyReservation("ANY_RESERVATION"),
  noReservation("NO_RESERVATION"),
  specificReservation("SPECIFIC_RESERVATION"),
  unspecified("UNSPECIFIED");

  static ReservationAffinityConsumeReservationTypeComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "ANY_RESERVATION" => .anyReservation,
    "NO_RESERVATION" => .noReservation,
    "SPECIFIC_RESERVATION" => .specificReservation,
    "UNSPECIFIED" => .unspecified,
    _ => throw ArgumentError(
      'Unknown ReservationAffinityConsumeReservationTypeComputeV1 value: $value',
    ),
  };
}
