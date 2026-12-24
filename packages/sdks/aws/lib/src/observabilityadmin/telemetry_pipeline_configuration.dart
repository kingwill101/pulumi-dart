// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryPipelineConfiguration({
  /// Pipeline configuration body. This is a YAML-encoded string defining the pipeline source, optional processors, and sinks.
  required final pulumi.Input<String> body,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'body': body};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(body: pulumi.decodeInput(map['body'], pulumi.decodeString));
  }
}
