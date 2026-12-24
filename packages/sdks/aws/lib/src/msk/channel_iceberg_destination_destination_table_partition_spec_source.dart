// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelIcebergDestinationDestinationTablePartitionSpecSource({
  /// Name of the source column. For `TIME_HOUR` partitioning this must be a timestamp column defined in the Glue Schema Registry schema.
  final pulumi.Input<String?>? sourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceName': ?sourceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
