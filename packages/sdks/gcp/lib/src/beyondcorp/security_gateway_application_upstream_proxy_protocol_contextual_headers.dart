// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_gateway_application_upstream_proxy_protocol_contextual_headers_device_info.dart';
import 'security_gateway_application_upstream_proxy_protocol_contextual_headers_group_info.dart';
import 'security_gateway_application_upstream_proxy_protocol_contextual_headers_user_info.dart';

class const SecurityGatewayApplicationUpstreamProxyProtocolContextualHeaders({
  /// Device info configuration.
  /// Structure is documented below.
  final pulumi.Input<
    SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersDeviceInfo?
  >?
  deviceInfo,

  /// Group info configuration.
  /// Structure is documented below.
  final pulumi.Input<
    SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersGroupInfo?
  >?
  groupInfo,

  /// Default output type for all enabled headers.
  /// Possible values are: `PROTOBUF`, `JSON`, `NONE`.
  final pulumi.Input<String?>? outputType,

  /// User info configuration.
  /// Structure is documented below.
  final pulumi.Input<
    SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersUserInfo?
  >?
  userInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersDeviceInfo,
            Map<String, dynamic>
          >(deviceInfo, (value) => value.toMap()),
      'groupInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersGroupInfo,
            Map<String, dynamic>
          >(groupInfo, (value) => value.toMap()),
      'outputType': ?outputType,
      'userInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersUserInfo,
            Map<String, dynamic>
          >(userInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceInfo: pulumi.decodeOptionalObjectInput(
        map['deviceInfo'],
        SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersDeviceInfo
            .fromMap,
      ),
      groupInfo: pulumi.decodeOptionalObjectInput(
        map['groupInfo'],
        SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersGroupInfo
            .fromMap,
      ),
      outputType: pulumi.decodeOptionalInput(
        map['outputType'],
        pulumi.decodeString,
      ),
      userInfo: pulumi.decodeOptionalObjectInput(
        map['userInfo'],
        SecurityGatewayApplicationUpstreamProxyProtocolContextualHeadersUserInfo
            .fromMap,
      ),
    );
  }
}
