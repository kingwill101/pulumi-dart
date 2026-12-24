// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a phone number for telephony integration. It allows for connecting a particular conversation over telephony.
class const GoogleCloudDialogflowV2beta1ConversationPhoneNumberResponse({
  /// The phone number to connect to this conversation.
  required final pulumi.Input<String> phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'phoneNumber': phoneNumber};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
    );
  }
}
