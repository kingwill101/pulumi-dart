// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContactChannelDeliveryAddress({
  /// Details to engage this contact channel. The expected format depends on the contact channel type and is described in the [`ContactChannelAddress` section of the SSM Contacts API Reference](https://docs.aws.amazon.com/incident-manager/latest/APIReference/API_SSMContacts_ContactChannelAddress.html).
  required final pulumi.Input<String> simpleAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'simpleAddress': simpleAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      simpleAddress: pulumi.decodeInput(
        map['simpleAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
