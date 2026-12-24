// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueueAppEngineRoutingOverride({
  /// (Output)
  /// The host that the task is sent to.
  final pulumi.Input<String?>? host,

  /// App instance.
  /// By default, the task is sent to an instance which is available when the task is attempted.
  final pulumi.Input<String?>? instance,

  /// App service.
  /// By default, the task is sent to the service which is the default service when the task is attempted.
  final pulumi.Input<String?>? service,

  /// App version.
  /// By default, the task is sent to the version which is the default version when the task is attempted.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'instance': ?instance,
      'service': ?service,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
