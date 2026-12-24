// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterBrokerNodeGroupInfoStorageInfoEbsStorageInfoProvisionedThroughput({
  /// Whether provisioned throughput is enabled or not. Default value: `false`.
  final pulumi.Input<bool?>? enabled,

  /// Throughput value of the EBS volumes for the data drive on each kafka broker node in MiB per second. The minimum value is `250`. The maximum value varies between broker type. You can refer to the valid values for the maximum volume throughput at the following [documentation on throughput bottlenecks](https://docs.aws.amazon.com/msk/latest/developerguide/msk-provision-throughput.html#throughput-bottlenecks).
  final pulumi.Input<int?>? volumeThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'volumeThroughput': ?volumeThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      volumeThroughput: pulumi.decodeOptionalInput(
        map['volumeThroughput'],
        pulumi.decodeInt,
      ),
    );
  }
}
