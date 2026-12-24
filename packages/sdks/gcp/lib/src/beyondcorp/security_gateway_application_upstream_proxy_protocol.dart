// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_gateway_application_upstream_proxy_protocol_contextual_headers.dart';

class const SecurityGatewayApplicationUpstreamProxyProtocol({
  /// The configuration for the proxy.
  final pulumi.Input<List<String>?>? allowedClientHeaders,

  /// Client IP configuration. The client IP address is included if true.
  final pulumi.Input<bool?>? clientIp,

  /// Configuration for the contextual headers.
  /// Structure is documented below.
  final pulumi.Input<
    SecurityGatewayApplicationUpstreamProxyProtocolContextualHeaders?
  >?
  contextualHeaders,

  /// Gateway identity configuration.
  /// Possible values are: `RESOURCE_NAME`.
  final pulumi.Input<String?>? gatewayIdentity,

  /// Custom resource specific headers along with the values.
  /// The names should conform to RFC 9110:
  /// &gt; Field names SHOULD constrain themselves to alphanumeric characters, "-",
  /// and ".", and SHOULD begin with a letter.
  /// &gt; Field values SHOULD contain only ASCII printable characters and tab.
  final pulumi.Input<Map<String, String>?>? metadataHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClientHeaders': ?allowedClientHeaders,
      'clientIp': ?clientIp,
      'contextualHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayApplicationUpstreamProxyProtocolContextualHeaders,
            Map<String, dynamic>
          >(contextualHeaders, (value) => value.toMap()),
      'gatewayIdentity': ?gatewayIdentity,
      'metadataHeaders': ?metadataHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedClientHeaders: pulumi.decodeOptionalInput(
        map['allowedClientHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientIp: pulumi.decodeOptionalInput(map['clientIp'], pulumi.decodeBool),
      contextualHeaders: pulumi.decodeOptionalObjectInput(
        map['contextualHeaders'],
        SecurityGatewayApplicationUpstreamProxyProtocolContextualHeaders
            .fromMap,
      ),
      gatewayIdentity: pulumi.decodeOptionalInput(
        map['gatewayIdentity'],
        pulumi.decodeString,
      ),
      metadataHeaders: pulumi.decodeOptionalInput(
        map['metadataHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
