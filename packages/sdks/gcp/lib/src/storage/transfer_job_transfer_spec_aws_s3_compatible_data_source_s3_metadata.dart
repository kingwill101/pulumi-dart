// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobTransferSpecAwsS3CompatibleDataSourceS3Metadata({
  /// Authentication and authorization method used by the storage service. When not specified, Transfer Service will attempt to determine right auth method to use.
  final pulumi.Input<String?>? authMethod,

  /// The Listing API to use for discovering objects. When not specified, Transfer Service will attempt to determine the right API to use.
  final pulumi.Input<String?>? listApi,

  /// The network protocol of the agent. When not specified, the default value of NetworkProtocol NETWORK_PROTOCOL_HTTPS is used.
  final pulumi.Input<String?>? protocol,

  /// API request model used to call the storage service. When not specified, the default value of RequestModel REQUEST_MODEL_VIRTUAL_HOSTED_STYLE is used.
  final pulumi.Input<String?>? requestModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMethod': ?authMethod,
      'listApi': ?listApi,
      'protocol': ?protocol,
      'requestModel': ?requestModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMethod: pulumi.decodeOptionalInput(
        map['authMethod'],
        pulumi.decodeString,
      ),
      listApi: pulumi.decodeOptionalInput(map['listApi'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      requestModel: pulumi.decodeOptionalInput(
        map['requestModel'],
        pulumi.decodeString,
      ),
    );
  }
}
