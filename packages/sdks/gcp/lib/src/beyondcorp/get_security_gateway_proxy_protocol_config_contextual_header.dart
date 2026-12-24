// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_gateway_proxy_protocol_config_contextual_header_device_info.dart';
import 'get_security_gateway_proxy_protocol_config_contextual_header_group_info.dart';
import 'get_security_gateway_proxy_protocol_config_contextual_header_user_info.dart';

class const GetSecurityGatewayProxyProtocolConfigContextualHeader({
  /// Device info configuration.
  required final pulumi.Input<
    List<GetSecurityGatewayProxyProtocolConfigContextualHeaderDeviceInfo>
  >
  deviceInfos,

  /// Group info configuration.
  required final pulumi.Input<
    List<GetSecurityGatewayProxyProtocolConfigContextualHeaderGroupInfo>
  >
  groupInfos,

  /// Default output type for all enabled headers. Possible values: ["PROTOBUF", "JSON", "NONE"]
  required final pulumi.Input<String> outputType,

  /// User info configuration.
  required final pulumi.Input<
    List<GetSecurityGatewayProxyProtocolConfigContextualHeaderUserInfo>
  >
  userInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceInfos':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityGatewayProxyProtocolConfigContextualHeaderDeviceInfo
            >,
            List<Map<String, dynamic>>
          >(
            deviceInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityGatewayProxyProtocolConfigContextualHeaderDeviceInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupInfos':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityGatewayProxyProtocolConfigContextualHeaderGroupInfo
            >,
            List<Map<String, dynamic>>
          >(
            groupInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityGatewayProxyProtocolConfigContextualHeaderGroupInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outputType': outputType,
      'userInfos':
          pulumi.Input.mapInputValue<
            List<GetSecurityGatewayProxyProtocolConfigContextualHeaderUserInfo>,
            List<Map<String, dynamic>>
          >(
            userInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityGatewayProxyProtocolConfigContextualHeaderUserInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceInfos: pulumi.decodeInput(
        map['deviceInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayProxyProtocolConfigContextualHeaderDeviceInfo
              .fromMap,
        ),
      ),
      groupInfos: pulumi.decodeInput(
        map['groupInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayProxyProtocolConfigContextualHeaderGroupInfo
              .fromMap,
        ),
      ),
      outputType: pulumi.decodeInput(map['outputType'], pulumi.decodeString),
      userInfos: pulumi.decodeInput(
        map['userInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayProxyProtocolConfigContextualHeaderUserInfo.fromMap,
        ),
      ),
    );
  }
}
