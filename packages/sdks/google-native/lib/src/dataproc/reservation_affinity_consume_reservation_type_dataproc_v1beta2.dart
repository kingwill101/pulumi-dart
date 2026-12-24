import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of reservation to consume
enum ReservationAffinityConsumeReservationTypeDataprocV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  noReservation("NO_RESERVATION"),
  anyReservation("ANY_RESERVATION"),
  specificReservation("SPECIFIC_RESERVATION");

  static ReservationAffinityConsumeReservationTypeDataprocV1beta2 fromValue(
    String value,
  ) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "NO_RESERVATION" => .noReservation,
    "ANY_RESERVATION" => .anyReservation,
    "SPECIFIC_RESERVATION" => .specificReservation,
    _ => throw ArgumentError(
      'Unknown ReservationAffinityConsumeReservationTypeDataprocV1beta2 value: $value',
    ),
  };
}
