// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AsyncTimeoutRuleResponse({
  final pulumi.Input<String?>? actionName,

  /// This is a TimeSpan property
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actionName': ?actionName, 'timeout': ?timeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeOptionalInput(
        map['actionName'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
