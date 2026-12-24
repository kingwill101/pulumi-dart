// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkedServiceAzureDatabricksInstancePool({
  /// Spark version of a the cluster.
  required final pulumi.Input<String> clusterVersion,

  /// Identifier of the instance pool within the linked ADB instance.
  required final pulumi.Input<String> instancePoolId,

  /// The max number of worker nodes. Set this value if you want to enable autoscaling between the `minNumberOfWorkers` and this value. Omit this value to use a fixed number of workers defined in the `minNumberOfWorkers` property.
  final pulumi.Input<int?>? maxNumberOfWorkers,

  /// The minimum number of worker nodes. Defaults to `1`.
  final pulumi.Input<int?>? minNumberOfWorkers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterVersion': clusterVersion,
      'instancePoolId': instancePoolId,
      'maxNumberOfWorkers': ?maxNumberOfWorkers,
      'minNumberOfWorkers': ?minNumberOfWorkers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterVersion: pulumi.decodeInput(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      instancePoolId: pulumi.decodeInput(
        map['instancePoolId'],
        pulumi.decodeString,
      ),
      maxNumberOfWorkers: pulumi.decodeOptionalInput(
        map['maxNumberOfWorkers'],
        pulumi.decodeInt,
      ),
      minNumberOfWorkers: pulumi.decodeOptionalInput(
        map['minNumberOfWorkers'],
        pulumi.decodeInt,
      ),
    );
  }
}
