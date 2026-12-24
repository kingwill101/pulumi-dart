// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_response_java_agent.dart';

/// Java app configuration
class const RuntimeResponseJava({
  /// Enable jmx core metrics for the java app
  final pulumi.Input<bool?>? enableMetrics,

  /// Diagnostic capabilities achieved by java agent
  final pulumi.Input<RuntimeResponseJavaAgent?>? javaAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMetrics': ?enableMetrics,
      'javaAgent':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeResponseJavaAgent,
            Map<String, dynamic>
          >(javaAgent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMetrics: pulumi.decodeOptionalInput(
        map['enableMetrics'],
        pulumi.decodeBool,
      ),
      javaAgent: pulumi.decodeOptionalObjectInput(
        map['javaAgent'],
        RuntimeResponseJavaAgent.fromMap,
      ),
    );
  }
}
