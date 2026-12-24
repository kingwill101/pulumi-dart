// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsConfigRuntimeConfigAppHubWorkload({
  /// (Output)
  /// The criticality of the App Hub Workload.
  final pulumi.Input<String?>? criticality,

  /// (Output)
  /// The environment of the App Hub Workload.
  final pulumi.Input<String?>? environment,

  /// (Output)
  /// Output only. The name of the App Hub Workload.
  /// Format:
  /// `projects/{project}/locations/{location}/applications/{application}/workloads/{workload}`.
  final pulumi.Input<String?>? workload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criticality': ?criticality,
      'environment': ?environment,
      'workload': ?workload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criticality: pulumi.decodeOptionalInput(
        map['criticality'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      workload: pulumi.decodeOptionalInput(
        map['workload'],
        pulumi.decodeString,
      ),
    );
  }
}
