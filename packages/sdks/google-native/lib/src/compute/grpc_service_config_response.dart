// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'call_credentials_response.dart';
import 'channel_credentials_response.dart';

/// [Deprecated] gRPC config to access the SDS server. gRPC config to access the SDS server.
class const GrpcServiceConfigResponse({
  /// The call credentials to access the SDS server.
  required final pulumi.Input<CallCredentialsResponse> callCredentials,

  /// The channel credentials to access the SDS server.
  required final pulumi.Input<ChannelCredentialsResponse> channelCredentials,

  /// The target URI of the SDS server.
  required final pulumi.Input<String> targetUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callCredentials':
          pulumi.Input.mapInputValue<
            CallCredentialsResponse,
            Map<String, dynamic>
          >(callCredentials, (value) => value.toMap()),
      'channelCredentials':
          pulumi.Input.mapInputValue<
            ChannelCredentialsResponse,
            Map<String, dynamic>
          >(channelCredentials, (value) => value.toMap()),
      'targetUri': targetUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callCredentials: pulumi.decodeObjectInput(
        map['callCredentials'],
        CallCredentialsResponse.fromMap,
      ),
      channelCredentials: pulumi.decodeObjectInput(
        map['channelCredentials'],
        ChannelCredentialsResponse.fromMap,
      ),
      targetUri: pulumi.decodeInput(map['targetUri'], pulumi.decodeString),
    );
  }
}
