// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An SMS receiver.
class const SmsReceiverResponse({
  /// The country code of the SMS receiver.
  required final pulumi.Input<String> countryCode,

  /// The name of the SMS receiver. Names must be unique across all receivers within an action group.
  required final pulumi.Input<String> name,

  /// The phone number of the SMS receiver.
  required final pulumi.Input<String> phoneNumber,

  /// The status of the receiver.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countryCode': countryCode,
      'name': name,
      'phoneNumber': phoneNumber,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countryCode: pulumi.decodeInput(map['countryCode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
