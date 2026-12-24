// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the configuration to be used for creating workers in the pool.
class const WorkerConfigCloudbuildV1beta1({
  /// Size of the disk attached to the worker, in GB. See [Worker pool config file](https://cloud.google.com/cloud-build/docs/custom-workers/worker-pool-config-file). Specify a value of up to 1000. If `0` is specified, Cloud Build will use a standard disk size.
  final pulumi.Input<String?>? diskSizeGb,

  /// Machine type of a worker, such as `n1-standard-1`. See [Worker pool config file](https://cloud.google.com/cloud-build/docs/custom-workers/worker-pool-config-file). If left blank, Cloud Build will use `n1-standard-1`.
  final pulumi.Input<String?>? machineType,

  /// If true, workers are created without any public address, which prevents network egress to public IPs.
  final pulumi.Input<bool?>? noExternalIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGb': ?diskSizeGb,
      'machineType': ?machineType,
      'noExternalIp': ?noExternalIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      noExternalIp: pulumi.decodeOptionalInput(
        map['noExternalIp'],
        pulumi.decodeBool,
      ),
    );
  }
}
