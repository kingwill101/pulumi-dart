import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the partition date source for the partitioned prefix. PartitionDateSource can be EventTime or DeliveryTime.
enum PartitionedPrefixPartitionDateSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deliveryTime("DeliveryTime"),
  eventTime("EventTime");

  static PartitionedPrefixPartitionDateSource fromValue(String value) =>
      switch (value) {
        "DeliveryTime" => .deliveryTime,
        "EventTime" => .eventTime,
        _ => throw ArgumentError(
          'Unknown PartitionedPrefixPartitionDateSource value: $value',
        ),
      };
}
