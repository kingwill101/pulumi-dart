// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Action that need to performed.
class const AccessControlListActionResponse({
  /// Name of the counter block to get match count information.
  final pulumi.Input<String?>? counterName,

  /// Type of actions that can be performed.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'counterName': ?counterName, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      counterName: pulumi.decodeOptionalInput(
        map['counterName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
