// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// S3CompatibleMetadata contains the metadata fields that apply to the basic types of S3-compatible data providers.
class const S3CompatibleMetadataResponse({
  /// Specifies the authentication and authorization method used by the storage service. When not specified, Transfer Service will attempt to determine right auth method to use.
  required final pulumi.Input<String> authMethod,

  /// The Listing API to use for discovering objects. When not specified, Transfer Service will attempt to determine the right API to use.
  required final pulumi.Input<String> listApi,

  /// Specifies the network protocol of the agent. When not specified, the default value of NetworkProtocol NETWORK_PROTOCOL_HTTPS is used.
  required final pulumi.Input<String> protocol,

  /// Specifies the API request model used to call the storage service. When not specified, the default value of RequestModel REQUEST_MODEL_VIRTUAL_HOSTED_STYLE is used.
  required final pulumi.Input<String> requestModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMethod': authMethod,
      'listApi': listApi,
      'protocol': protocol,
      'requestModel': requestModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMethod: pulumi.decodeInput(map['authMethod'], pulumi.decodeString),
      listApi: pulumi.decodeInput(map['listApi'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      requestModel: pulumi.decodeInput(
        map['requestModel'],
        pulumi.decodeString,
      ),
    );
  }
}
