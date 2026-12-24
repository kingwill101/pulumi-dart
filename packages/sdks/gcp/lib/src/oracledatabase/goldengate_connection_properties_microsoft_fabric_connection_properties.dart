// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesMicrosoftFabricConnectionProperties({
  /// Azure client ID of the application.
  final pulumi.Input<String?>? clientId,

  /// Client secret associated with the client id.
  final pulumi.Input<String?>? clientSecret,

  /// Optional Microsoft Fabric service endpoint.
  /// Default value: https://onelake.dfs.fabric.microsoft.com
  final pulumi.Input<String?>? endpoint,

  /// The technology type of MicrosoftFabricConnection.
  final pulumi.Input<String?>? technologyType,

  /// Azure tenant ID of the application.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'endpoint': ?endpoint,
      'technologyType': ?technologyType,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
