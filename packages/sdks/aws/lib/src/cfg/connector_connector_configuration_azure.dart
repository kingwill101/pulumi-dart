// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorConnectorConfigurationAzure({
  /// Azure application (client) identifier that AWS uses to authenticate to the Azure environment.
  required final pulumi.Input<String> clientIdentifier,

  /// Azure (Microsoft Entra ID) tenant identifier.
  required final pulumi.Input<String> tenantIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIdentifier': clientIdentifier,
      'tenantIdentifier': tenantIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIdentifier: pulumi.decodeInput(
        map['clientIdentifier'],
        pulumi.decodeString,
      ),
      tenantIdentifier: pulumi.decodeInput(
        map['tenantIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
