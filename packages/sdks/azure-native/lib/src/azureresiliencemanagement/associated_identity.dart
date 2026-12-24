// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of associated identity linked with the various resources.
class const AssociatedIdentity({
  /// Identity type linked with the resource
  required final pulumi.Input<dynamic> type,

  /// User assigned identity id linked with the resource
  final pulumi.Input<String?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'userAssignedIdentity': ?userAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], (value) => value),
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
