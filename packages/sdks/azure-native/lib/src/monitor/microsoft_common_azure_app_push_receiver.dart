// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Azure mobile App push notification receiver.
class const MicrosoftCommonAzureAppPushReceiver({
  /// The email address registered for the Azure mobile app.
  required final pulumi.Input<String> emailAddress,

  /// The name of the Azure mobile app push receiver. Names must be unique across all receivers within an action group.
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
