// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Postdeploy contains the postdeploy job configuration information.
class const Postdeploy({
  /// Optional. A sequence of Skaffold custom actions to invoke during execution of the postdeploy job.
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
