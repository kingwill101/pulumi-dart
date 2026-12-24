// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_compatible_metadata_auth_method.dart';
import 's3_compatible_metadata_list_api.dart';
import 's3_compatible_metadata_protocol.dart';
import 's3_compatible_metadata_request_model.dart';

/// S3CompatibleMetadata contains the metadata fields that apply to the basic types of S3-compatible data providers.
class const S3CompatibleMetadata({
  /// Specifies the authentication and authorization method used by the storage service. When not specified, Transfer Service will attempt to determine right auth method to use.
  final pulumi.Input<S3CompatibleMetadataAuthMethod?>? authMethod,

  /// The Listing API to use for discovering objects. When not specified, Transfer Service will attempt to determine the right API to use.
  final pulumi.Input<S3CompatibleMetadataListApi?>? listApi,

  /// Specifies the network protocol of the agent. When not specified, the default value of NetworkProtocol NETWORK_PROTOCOL_HTTPS is used.
  final pulumi.Input<S3CompatibleMetadataProtocol?>? protocol,

  /// Specifies the API request model used to call the storage service. When not specified, the default value of RequestModel REQUEST_MODEL_VIRTUAL_HOSTED_STYLE is used.
  final pulumi.Input<S3CompatibleMetadataRequestModel?>? requestModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            S3CompatibleMetadataAuthMethod,
            String
          >(authMethod, (value) => value.wireValue),
      'listApi':
          ?pulumi.Input.mapOptionalInputValue<
            S3CompatibleMetadataListApi,
            String
          >(listApi, (value) => value.wireValue),
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            S3CompatibleMetadataProtocol,
            String
          >(protocol, (value) => value.wireValue),
      'requestModel':
          ?pulumi.Input.mapOptionalInputValue<
            S3CompatibleMetadataRequestModel,
            String
          >(requestModel, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMethod: pulumi.decodeEnumOptionalInput(
        map['authMethod'],
        S3CompatibleMetadataAuthMethod.fromValue,
      ),
      listApi: pulumi.decodeEnumOptionalInput(
        map['listApi'],
        S3CompatibleMetadataListApi.fromValue,
      ),
      protocol: pulumi.decodeEnumOptionalInput(
        map['protocol'],
        S3CompatibleMetadataProtocol.fromValue,
      ),
      requestModel: pulumi.decodeEnumOptionalInput(
        map['requestModel'],
        S3CompatibleMetadataRequestModel.fromValue,
      ),
    );
  }
}
