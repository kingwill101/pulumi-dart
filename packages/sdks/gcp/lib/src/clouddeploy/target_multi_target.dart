// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TargetMultiTarget({
  /// Required. The targetIds of this multiTarget.
  required final pulumi.Input<List<String>> targetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetIds': targetIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetIds: pulumi.decodeInput(
        map['targetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
