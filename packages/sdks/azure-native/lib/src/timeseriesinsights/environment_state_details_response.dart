// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An object that contains the details about an environment's state.
class const EnvironmentStateDetailsResponse({
  /// Contains the code that represents the reason of an environment being in a particular state. Can be used to programmatically handle specific cases.
  final pulumi.Input<String?>? code,

  /// A message that describes the state in detail.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
