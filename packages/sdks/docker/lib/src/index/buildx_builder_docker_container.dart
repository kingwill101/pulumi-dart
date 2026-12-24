// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BuildxBuilderDockerContainer({
  /// Sets the cgroup parent of the container if Docker is using the "cgroupfs" driver.
  final pulumi.Input<String?>? cgroupParent,

  /// Sets the CPU CFS scheduler period for the container.
  final pulumi.Input<String?>? cpuPeriod,

  /// Imposes a CPU CFS quota on the container.
  final pulumi.Input<String?>? cpuQuota,

  /// Configures CPU shares (relative weight) of the container.
  final pulumi.Input<String?>? cpuShares,

  /// Limits the set of CPU cores the container can use.
  final pulumi.Input<String?>? cpusetCpus,

  /// Limits the set of CPU memory nodes the container can use.
  final pulumi.Input<String?>? cpusetMems,

  /// Automatically load images to the Docker Engine image store. Defaults to `false`
  final pulumi.Input<bool?>? defaultLoad,

  /// Sets environment variables in the container.
  final pulumi.Input<Map<String, String>?>? env,

  /// Sets the BuildKit image to use for the container.
  final pulumi.Input<String?>? image,

  /// Sets the amount of memory the container can use.
  final pulumi.Input<String?>? memory,

  /// Sets the memory swap limit for the container.
  final pulumi.Input<String?>? memorySwap,

  /// Sets the network mode for the container.
  final pulumi.Input<String?>? network,

  /// Sets the container's restart policy.
  final pulumi.Input<String?>? restartPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cgroupParent': ?cgroupParent,
      'cpuPeriod': ?cpuPeriod,
      'cpuQuota': ?cpuQuota,
      'cpuShares': ?cpuShares,
      'cpusetCpus': ?cpusetCpus,
      'cpusetMems': ?cpusetMems,
      'defaultLoad': ?defaultLoad,
      'env': ?env,
      'image': ?image,
      'memory': ?memory,
      'memorySwap': ?memorySwap,
      'network': ?network,
      'restartPolicy': ?restartPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cgroupParent: pulumi.decodeOptionalInput(
        map['cgroupParent'],
        pulumi.decodeString,
      ),
      cpuPeriod: pulumi.decodeOptionalInput(
        map['cpuPeriod'],
        pulumi.decodeString,
      ),
      cpuQuota: pulumi.decodeOptionalInput(
        map['cpuQuota'],
        pulumi.decodeString,
      ),
      cpuShares: pulumi.decodeOptionalInput(
        map['cpuShares'],
        pulumi.decodeString,
      ),
      cpusetCpus: pulumi.decodeOptionalInput(
        map['cpusetCpus'],
        pulumi.decodeString,
      ),
      cpusetMems: pulumi.decodeOptionalInput(
        map['cpusetMems'],
        pulumi.decodeString,
      ),
      defaultLoad: pulumi.decodeOptionalInput(
        map['defaultLoad'],
        pulumi.decodeBool,
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      memorySwap: pulumi.decodeOptionalInput(
        map['memorySwap'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      restartPolicy: pulumi.decodeOptionalInput(
        map['restartPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
