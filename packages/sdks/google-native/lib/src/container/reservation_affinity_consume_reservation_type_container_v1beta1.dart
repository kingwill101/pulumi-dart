import 'package:pulumi/pulumi.dart' as pulumi;

/// Corresponds to the type of reservation consumption.
enum ReservationAffinityConsumeReservationTypeContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  noReservation("NO_RESERVATION"),
  anyReservation("ANY_RESERVATION"),
  specificReservation("SPECIFIC_RESERVATION");

  static ReservationAffinityConsumeReservationTypeContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "NO_RESERVATION" => .noReservation,
    "ANY_RESERVATION" => .anyReservation,
    "SPECIFIC_RESERVATION" => .specificReservation,
    _ => throw ArgumentError(
      'Unknown ReservationAffinityConsumeReservationTypeContainerV1beta1 value: $value',
    ),
  };
}
