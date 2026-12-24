// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsV2AzureStaticWebAppV2({
  /// The ID of the Client to use to authenticate with Azure Static Web App Authentication.
  required final pulumi.Input<String> clientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': clientId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
    );
  }
}
