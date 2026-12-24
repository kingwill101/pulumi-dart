// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigInitializationAction({
  /// Required. Cloud Storage URI of executable file.
  final pulumi.Input<String?>? executableFile,

  /// Amount of time executable has to complete. Default is 10 minutes (see JSON representation of [JSON Mapping - Language Guide (proto 3)](https://developers.google.com/protocol-buffers/docs/proto3#json)). Cluster creation fails with an explanatory error message (the name of the executable that caused the error and the exceeded timeout period) if the executable is not completed at end of the timeout period.
  final pulumi.Input<String?>? executionTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executableFile': ?executableFile,
      'executionTimeout': ?executionTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executableFile: pulumi.decodeOptionalInput(
        map['executableFile'],
        pulumi.decodeString,
      ),
      executionTimeout: pulumi.decodeOptionalInput(
        map['executionTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
