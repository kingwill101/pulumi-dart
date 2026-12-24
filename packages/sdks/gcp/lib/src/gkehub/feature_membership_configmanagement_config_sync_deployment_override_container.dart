// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureMembershipConfigmanagementConfigSyncDeploymentOverrideContainer({
  /// The name of the container.
  final pulumi.Input<String?>? containerName,

  /// The CPU limit of the container.
  final pulumi.Input<String?>? cpuLimit,

  /// The CPU request of the container.
  final pulumi.Input<String?>? cpuRequest,

  /// The memory limit of the container.
  final pulumi.Input<String?>? memoryLimit,

  /// The memory request of the container.
  final pulumi.Input<String?>? memoryRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'cpuLimit': ?cpuLimit,
      'cpuRequest': ?cpuRequest,
      'memoryLimit': ?memoryLimit,
      'memoryRequest': ?memoryRequest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      cpuLimit: pulumi.decodeOptionalInput(
        map['cpuLimit'],
        pulumi.decodeString,
      ),
      cpuRequest: pulumi.decodeOptionalInput(
        map['cpuRequest'],
        pulumi.decodeString,
      ),
      memoryLimit: pulumi.decodeOptionalInput(
        map['memoryLimit'],
        pulumi.decodeString,
      ),
      memoryRequest: pulumi.decodeOptionalInput(
        map['memoryRequest'],
        pulumi.decodeString,
      ),
    );
  }
}
