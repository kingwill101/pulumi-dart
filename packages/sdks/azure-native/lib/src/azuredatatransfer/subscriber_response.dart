// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriberResponse({
  /// Email of the subscriber
  final pulumi.Input<String?>? email,

  /// Number specifying what notifications to receive
  final pulumi.Input<double?>? notifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email, 'notifications': ?notifications};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        pulumi.decodeNumber,
      ),
    );
  }
}
