// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_gateway_proxy_protocol_config_contextual_headers_device_info.dart';
import 'security_gateway_proxy_protocol_config_contextual_headers_group_info.dart';
import 'security_gateway_proxy_protocol_config_contextual_headers_user_info.dart';

class const SecurityGatewayProxyProtocolConfigContextualHeaders({
  /// Device info configuration.
  /// Structure is documented below.
  final pulumi.Input<
    SecurityGatewayProxyProtocolConfigContextualHeadersDeviceInfo?
  >?
  deviceInfo,

  /// Group info configuration.
  /// Structure is documented below.
  final pulumi.Input<
    SecurityGatewayProxyProtocolConfigContextualHeadersGroupInfo?
  >?
  groupInfo,

  /// Default output type for all enabled headers.
  /// Possible values are: `PROTOBUF`, `JSON`, `NONE`.
  final pulumi.Input<String?>? outputType,

  /// User info configuration.
  /// Structure is documented below.
  final pulumi.Input<
    SecurityGatewayProxyProtocolConfigContextualHeadersUserInfo?
  >?
  userInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayProxyProtocolConfigContextualHeadersDeviceInfo,
            Map<String, dynamic>
          >(deviceInfo, (value) => value.toMap()),
      'groupInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayProxyProtocolConfigContextualHeadersGroupInfo,
            Map<String, dynamic>
          >(groupInfo, (value) => value.toMap()),
      'outputType': ?outputType,
      'userInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayProxyProtocolConfigContextualHeadersUserInfo,
            Map<String, dynamic>
          >(userInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceInfo: pulumi.decodeOptionalObjectInput(
        map['deviceInfo'],
        SecurityGatewayProxyProtocolConfigContextualHeadersDeviceInfo.fromMap,
      ),
      groupInfo: pulumi.decodeOptionalObjectInput(
        map['groupInfo'],
        SecurityGatewayProxyProtocolConfigContextualHeadersGroupInfo.fromMap,
      ),
      outputType: pulumi.decodeOptionalInput(
        map['outputType'],
        pulumi.decodeString,
      ),
      userInfo: pulumi.decodeOptionalObjectInput(
        map['userInfo'],
        SecurityGatewayProxyProtocolConfigContextualHeadersUserInfo.fromMap,
      ),
    );
  }
}
