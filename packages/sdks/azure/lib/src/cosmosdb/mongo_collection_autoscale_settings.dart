// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MongoCollectionAutoscaleSettings({
  /// The maximum throughput of the MongoDB collection (RU/s). Must be between `1,000` and `1,000,000`. Must be set in increments of `1,000`. Conflicts with `throughput`.
  final pulumi.Input<int?>? maxThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxThroughput': ?maxThroughput};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxThroughput: pulumi.decodeOptionalInput(
        map['maxThroughput'],
        pulumi.decodeInt,
      ),
    );
  }
}
