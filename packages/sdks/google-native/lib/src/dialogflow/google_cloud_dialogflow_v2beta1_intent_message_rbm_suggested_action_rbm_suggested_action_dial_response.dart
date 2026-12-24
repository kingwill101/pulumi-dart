// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Opens the user's default dialer app with the specified phone number but does not dial automatically.
class const GoogleCloudDialogflowV2beta1IntentMessageRbmSuggestedActionRbmSuggestedActionDialResponse({
  /// The phone number to fill in the default dialer app. This field should be in [E.164](https://en.wikipedia.org/wiki/E.164) format. An example of a correctly formatted phone number: +15556767888.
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
