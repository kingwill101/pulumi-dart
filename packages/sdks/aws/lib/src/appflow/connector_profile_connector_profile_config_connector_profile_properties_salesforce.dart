// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSalesforce({
  /// Location of the Zendesk resource.
  final pulumi.Input<String?>? instanceUrl,

  /// Whether the connector profile applies to a sandbox or production environment.
  final pulumi.Input<bool?>? isSandboxEnvironment,

  /// Whether Amazon AppFlow uses the private network to send metadata and authorization calls to Salesforce. Amazon AppFlow sends private calls through AWS PrivateLink. These calls travel through AWS infrastructure without being exposed to the public internet.
  final pulumi.Input<bool?>? usePrivatelinkForMetadataAndAuthorization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceUrl': ?instanceUrl,
      'isSandboxEnvironment': ?isSandboxEnvironment,
      'usePrivatelinkForMetadataAndAuthorization':
          ?usePrivatelinkForMetadataAndAuthorization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceUrl: pulumi.decodeOptionalInput(
        map['instanceUrl'],
        pulumi.decodeString,
      ),
      isSandboxEnvironment: pulumi.decodeOptionalInput(
        map['isSandboxEnvironment'],
        pulumi.decodeBool,
      ),
      usePrivatelinkForMetadataAndAuthorization: pulumi.decodeOptionalInput(
        map['usePrivatelinkForMetadataAndAuthorization'],
        pulumi.decodeBool,
      ),
    );
  }
}
