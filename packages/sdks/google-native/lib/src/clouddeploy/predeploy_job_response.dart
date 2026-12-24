// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A predeploy Job.
class const PredeployJobResponse({
  /// The custom actions that the predeploy Job executes.
  required final pulumi.Input<List<String>> actions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actions': actions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
