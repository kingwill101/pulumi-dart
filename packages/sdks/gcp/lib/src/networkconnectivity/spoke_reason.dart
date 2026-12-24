// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpokeReason({
  /// The code associated with this reason.
  final pulumi.Input<String?>? code,

  /// Human-readable details about this reason.
  final pulumi.Input<String?>? message,

  /// Additional information provided by the user in the RejectSpoke call.
  final pulumi.Input<String?>? userDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'message': ?message,
      'userDetails': ?userDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      userDetails: pulumi.decodeOptionalInput(
        map['userDetails'],
        pulumi.decodeString,
      ),
    );
  }
}
