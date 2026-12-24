// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the registration for the Azure Static Web Apps provider
class const AzureStaticWebAppsRegistrationResponse({
  /// The Client ID of the app used for login.
  final pulumi.Input<String?>? clientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': ?clientId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
    );
  }
}
