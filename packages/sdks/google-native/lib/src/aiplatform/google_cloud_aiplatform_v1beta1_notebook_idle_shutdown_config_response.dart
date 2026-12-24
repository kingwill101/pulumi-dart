// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The idle shutdown configuration of NotebookRuntimeTemplate, which contains the idle_timeout as required field.
class const GoogleCloudAiplatformV1beta1NotebookIdleShutdownConfigResponse({
  /// Whether Idle Shutdown is disabled in this NotebookRuntimeTemplate.
  required final pulumi.Input<bool> idleShutdownDisabled,

  /// Duration is accurate to the second. In Notebook, Idle Timeout is accurate to minute so the range of idle_timeout (second) is: 10 * 60 ~ 1440 * 60.
  required final pulumi.Input<String> idleTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleShutdownDisabled': idleShutdownDisabled,
      'idleTimeout': idleTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleShutdownDisabled: pulumi.decodeInput(
        map['idleShutdownDisabled'],
        pulumi.decodeBool,
      ),
      idleTimeout: pulumi.decodeInput(map['idleTimeout'], pulumi.decodeString),
    );
  }
}
