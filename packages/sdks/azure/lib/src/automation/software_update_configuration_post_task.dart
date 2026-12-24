// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SoftwareUpdateConfigurationPostTask({
  /// Specifies a map of parameters for the task.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the runbook for the post task.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameters': ?parameters, 'source': ?source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
