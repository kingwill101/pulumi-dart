// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateHelmUpgradeConfiguration properties.
class const AkriConnectorTemplateHelmUpgradeConfigurationResponse({
  /// If set, the operation will be atomic. If the operation fails, all changes will be rolled back.
  final pulumi.Input<bool?>? atomic,

  /// Disable pre/post upgrade hooks for the operation.
  final pulumi.Input<bool?>? disableHooks,

  /// Time to wait for any individual Kubernetes operation (like `Jobs` for hooks).
  final pulumi.Input<int?>? timeout,

  /// If set, the operation will wait until all Pods, PVCs, Services, and minimum number of Pods of a `Deployment`, `StatefulSet`, or `ReplicaSet` are in a ready state before marking the release as successful.
  final pulumi.Input<bool?>? wait,

  /// If set, the operation will wait for jobs to complete before marking the release as successful.
  final pulumi.Input<bool?>? waitForJobs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'atomic': ?atomic,
      'disableHooks': ?disableHooks,
      'timeout': ?timeout,
      'wait': ?wait,
      'waitForJobs': ?waitForJobs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atomic: pulumi.decodeOptionalInput(map['atomic'], pulumi.decodeBool),
      disableHooks: pulumi.decodeOptionalInput(
        map['disableHooks'],
        pulumi.decodeBool,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      wait: pulumi.decodeOptionalInput(map['wait'], pulumi.decodeBool),
      waitForJobs: pulumi.decodeOptionalInput(
        map['waitForJobs'],
        pulumi.decodeBool,
      ),
    );
  }
}
