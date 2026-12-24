// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGroupAzureAppPushReceiver({
  /// The email address of the user signed into the mobile app who will receive push notifications from this receiver.
  required final pulumi.Input<String> emailAddress,

  /// The name of the Azure app push receiver.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'emailAddress': emailAddress, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
