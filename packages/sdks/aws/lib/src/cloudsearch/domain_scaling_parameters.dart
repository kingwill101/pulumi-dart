// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainScalingParameters({
  /// The instance type that you want to preconfigure for your domain. See the [AWS documentation](https://docs.aws.amazon.com/cloudsearch/latest/developerguide/API_ScalingParameters.html) for valid values.
  final pulumi.Input<String?>? desiredInstanceType,

  /// The number of partitions you want to preconfigure for your domain. Only valid when you select `search.2xlarge` as the instance type.
  final pulumi.Input<int?>? desiredPartitionCount,

  /// The number of replicas you want to preconfigure for each index partition.
  final pulumi.Input<int?>? desiredReplicationCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredInstanceType': ?desiredInstanceType,
      'desiredPartitionCount': ?desiredPartitionCount,
      'desiredReplicationCount': ?desiredReplicationCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredInstanceType: pulumi.decodeOptionalInput(
        map['desiredInstanceType'],
        pulumi.decodeString,
      ),
      desiredPartitionCount: pulumi.decodeOptionalInput(
        map['desiredPartitionCount'],
        pulumi.decodeInt,
      ),
      desiredReplicationCount: pulumi.decodeOptionalInput(
        map['desiredReplicationCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
