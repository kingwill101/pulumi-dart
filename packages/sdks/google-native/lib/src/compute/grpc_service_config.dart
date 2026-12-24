// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'call_credentials.dart';
import 'channel_credentials.dart';

/// [Deprecated] gRPC config to access the SDS server. gRPC config to access the SDS server.
class const GrpcServiceConfig({
  /// The call credentials to access the SDS server.
  final pulumi.Input<CallCredentials?>? callCredentials,

  /// The channel credentials to access the SDS server.
  final pulumi.Input<ChannelCredentials?>? channelCredentials,

  /// The target URI of the SDS server.
  final pulumi.Input<String?>? targetUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            CallCredentials,
            Map<String, dynamic>
          >(callCredentials, (value) => value.toMap()),
      'channelCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelCredentials,
            Map<String, dynamic>
          >(channelCredentials, (value) => value.toMap()),
      'targetUri': ?targetUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callCredentials: pulumi.decodeOptionalObjectInput(
        map['callCredentials'],
        CallCredentials.fromMap,
      ),
      channelCredentials: pulumi.decodeOptionalObjectInput(
        map['channelCredentials'],
        ChannelCredentials.fromMap,
      ),
      targetUri: pulumi.decodeOptionalInput(
        map['targetUri'],
        pulumi.decodeString,
      ),
    );
  }
}
