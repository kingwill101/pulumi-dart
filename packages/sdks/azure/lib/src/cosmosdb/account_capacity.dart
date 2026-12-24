// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountCapacity({
  /// The total throughput limit imposed on this Cosmos DB account (RU/s). Possible values are at least `-1`. `-1` means no limit.
  required final pulumi.Input<int> totalThroughputLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'totalThroughputLimit': totalThroughputLimit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      totalThroughputLimit: pulumi.decodeInput(
        map['totalThroughputLimit'],
        pulumi.decodeInt,
      ),
    );
  }
}
