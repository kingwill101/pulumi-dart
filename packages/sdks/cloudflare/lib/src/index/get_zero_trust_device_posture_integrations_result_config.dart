// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDevicePostureIntegrationsResultConfig({
  /// The Workspace One API URL provided in the Workspace One Admin Dashboard.
  required final pulumi.Input<String> apiUrl,

  /// The Workspace One Authorization URL depending on your region.
  required final pulumi.Input<String> authUrl,

  /// The Workspace One client ID provided in the Workspace One Admin Dashboard.
  required final pulumi.Input<String> clientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiUrl': apiUrl,
      'authUrl': authUrl,
      'clientId': clientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiUrl: pulumi.decodeInput(map['apiUrl'], pulumi.decodeString),
      authUrl: pulumi.decodeInput(map['authUrl'], pulumi.decodeString),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
    );
  }
}
