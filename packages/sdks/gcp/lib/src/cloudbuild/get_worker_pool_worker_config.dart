// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerPoolWorkerConfig({
  /// Size of the disk attached to the worker, in GB. See [Worker pool config file](https://cloud.google.com/cloud-build/docs/custom-workers/worker-pool-config-file). Specify a value of up to 1000. If `0` is specified, Cloud Build will use a standard disk size.
  required final pulumi.Input<int> diskSizeGb,

  /// Enable nested virtualization on the worker, if supported by the machine type. See [Worker pool config file](https://cloud.google.com/build/docs/private-pools/worker-pool-config-file-schema). If left blank, Cloud Build will set this to false.
  required final pulumi.Input<bool> enableNestedVirtualization,

  /// Machine type of a worker, such as `n1-standard-1`. See [Worker pool config file](https://cloud.google.com/cloud-build/docs/custom-workers/worker-pool-config-file). If left blank, Cloud Build will use `n1-standard-1`.
  required final pulumi.Input<String> machineType,

  /// If true, workers are created without any public address, which prevents network egress to public IPs.
  required final pulumi.Input<bool> noExternalIp,

  /// The release or release channel to use for the worker. Possible values are `rapid`, `regular`, `stable`, or a specific release version.
  required final pulumi.Input<String> workerRelease,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGb': diskSizeGb,
      'enableNestedVirtualization': enableNestedVirtualization,
      'machineType': machineType,
      'noExternalIp': noExternalIp,
      'workerRelease': workerRelease,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      enableNestedVirtualization: pulumi.decodeInput(
        map['enableNestedVirtualization'],
        pulumi.decodeBool,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      noExternalIp: pulumi.decodeInput(map['noExternalIp'], pulumi.decodeBool),
      workerRelease: pulumi.decodeInput(
        map['workerRelease'],
        pulumi.decodeString,
      ),
    );
  }
}
