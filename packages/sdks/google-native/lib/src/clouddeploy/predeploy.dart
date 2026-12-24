// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Predeploy contains the predeploy job configuration information.
class const Predeploy({
  /// Optional. A sequence of Skaffold custom actions to invoke during execution of the predeploy job.
  final pulumi.Input<List<String>?>? actions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actions': ?actions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
