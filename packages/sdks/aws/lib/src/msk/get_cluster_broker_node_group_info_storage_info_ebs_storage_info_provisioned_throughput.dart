// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput({
  /// Whether provisioned throughput is enabled.
  required final pulumi.Input<bool> enabled,

  /// Throughput value of the EBS volumes for the data drive on each kafka broker node in MiB per second.
  required final pulumi.Input<int> volumeThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'volumeThroughput': volumeThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      volumeThroughput: pulumi.decodeInput(
        map['volumeThroughput'],
        pulumi.decodeInt,
      ),
    );
  }
}
