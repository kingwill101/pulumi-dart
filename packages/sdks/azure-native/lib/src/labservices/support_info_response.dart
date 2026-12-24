// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Support contact information and instructions.
class const SupportInfoResponse({
  /// Support contact email address.
  final pulumi.Input<String?>? email,

  /// Support instructions.
  final pulumi.Input<String?>? instructions,

  /// Support contact phone number.
  final pulumi.Input<String?>? phone,

  /// Support web address.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'instructions': ?instructions,
      'phone': ?phone,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      instructions: pulumi.decodeOptionalInput(
        map['instructions'],
        pulumi.decodeString,
      ),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
