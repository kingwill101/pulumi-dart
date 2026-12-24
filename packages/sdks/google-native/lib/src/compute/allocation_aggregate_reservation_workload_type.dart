import 'package:pulumi/pulumi.dart' as pulumi;

/// The workload type of the instances that will target this reservation.
enum AllocationAggregateReservationWorkloadType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  batch("BATCH"),
  serving("SERVING"),
  unspecified("UNSPECIFIED");

  static AllocationAggregateReservationWorkloadType fromValue(String value) =>
      switch (value) {
        "BATCH" => .batch,
        "SERVING" => .serving,
        "UNSPECIFIED" => .unspecified,
        _ => throw ArgumentError(
          'Unknown AllocationAggregateReservationWorkloadType value: $value',
        ),
      };
}
