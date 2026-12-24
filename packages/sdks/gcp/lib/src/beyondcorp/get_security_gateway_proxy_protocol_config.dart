// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_gateway_proxy_protocol_config_contextual_header.dart';

class const GetSecurityGatewayProxyProtocolConfig({
  /// The configuration for the proxy.
  required final pulumi.Input<List<String>> allowedClientHeaders,

  /// Client IP configuration. The client IP address is included if true.
  required final pulumi.Input<bool> clientIp,

  /// Configuration for the contextual headers.
  required final pulumi.Input<
    List<GetSecurityGatewayProxyProtocolConfigContextualHeader>
  >
  contextualHeaders,

  /// Gateway identity configuration. Possible values: ["RESOURCE_NAME"]
  required final pulumi.Input<String> gatewayIdentity,

  /// Custom resource specific headers along with the values.
  /// The names should conform to RFC 9110:
  /// &gt; Field names SHOULD constrain themselves to alphanumeric characters, "-",
  /// and ".", and SHOULD begin with a letter.
  /// &gt; Field values SHOULD contain only ASCII printable characters and tab.
  required final pulumi.Input<Map<String, String>> metadataHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClientHeaders': allowedClientHeaders,
      'clientIp': clientIp,
      'contextualHeaders':
          pulumi.Input.mapInputValue<
            List<GetSecurityGatewayProxyProtocolConfigContextualHeader>,
            List<Map<String, dynamic>>
          >(
            contextualHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityGatewayProxyProtocolConfigContextualHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayIdentity': gatewayIdentity,
      'metadataHeaders': metadataHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedClientHeaders: pulumi.decodeInput(
        map['allowedClientHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientIp: pulumi.decodeInput(map['clientIp'], pulumi.decodeBool),
      contextualHeaders: pulumi.decodeInput(
        map['contextualHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayProxyProtocolConfigContextualHeader.fromMap,
        ),
      ),
      gatewayIdentity: pulumi.decodeInput(
        map['gatewayIdentity'],
        pulumi.decodeString,
      ),
      metadataHeaders: pulumi.decodeInput(
        map['metadataHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
