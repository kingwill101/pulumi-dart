// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This type describes the resource limits for a given container. It describes the most amount of resources a container is allowed to use before being restarted.
class const ResourceLimitsResponse({
  /// CPU limits in cores. At present, only full cores are supported.
  final pulumi.Input<double?>? cpu,

  /// The memory limit in GB.
  final pulumi.Input<double?>? memoryInGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu, 'memoryInGB': ?memoryInGB};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      memoryInGB: pulumi.decodeOptionalInput(
        map['memoryInGB'],
        pulumi.decodeNumber,
      ),
    );
  }
}
