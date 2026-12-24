// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_config_config_ingress_origin_request_access.dart';

class const GetZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequest({
  /// For all L7 requests to this hostname, cloudflared will validate each request's Cf-Access-Jwt-Assertion request header.
  required final pulumi.Input<
    GetZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequestAccess
  >
  access,

  /// Path to the certificate authority (CA) for the certificate of your origin. This option should be used only if your certificate is not signed by Cloudflare.
  required final pulumi.Input<String> caPool,

  /// Timeout for establishing a new TCP connection to your origin server. This excludes the time taken to establish TLS, which is controlled by tlsTimeout.
  required final pulumi.Input<int> connectTimeout,

  /// Disables chunked transfer encoding. Useful if you are running a WSGI server.
  required final pulumi.Input<bool> disableChunkedEncoding,

  /// Attempt to connect to origin using HTTP2. Origin must be configured as https.
  required final pulumi.Input<bool> http2Origin,

  /// Sets the HTTP Host header on requests sent to the local service.
  required final pulumi.Input<String> httpHostHeader,

  /// Maximum number of idle keepalive connections between Tunnel and your origin. This does not restrict the total number of concurrent connections.
  required final pulumi.Input<int> keepAliveConnections,

  /// Timeout after which an idle keepalive connection can be discarded.
  required final pulumi.Input<int> keepAliveTimeout,

  /// Auto configure the Hostname on the origin server certificate.
  required final pulumi.Input<bool> matchSnItoHost,

  /// Disable the “happy eyeballs” algorithm for IPv4/IPv6 fallback if your local network has misconfigured one of the protocols.
  required final pulumi.Input<bool> noHappyEyeballs,

  /// Disables TLS verification of the certificate presented by your origin. Will allow any certificate from the origin to be accepted.
  required final pulumi.Input<bool> noTlsVerify,

  /// Hostname that cloudflared should expect from your origin server certificate.
  required final pulumi.Input<String> originServerName,

  /// cloudflared starts a proxy server to translate HTTP traffic into TCP when proxying, for example, SSH or RDP. This configures what type of proxy will be started. Valid options are: "" for the regular proxy and "socks" for a SOCKS5 proxy.
  required final pulumi.Input<String> proxyType,

  /// The timeout after which a TCP keepalive packet is sent on a connection between Tunnel and the origin server.
  required final pulumi.Input<int> tcpKeepAlive,

  /// Timeout for completing a TLS handshake to your origin server, if you have chosen to connect Tunnel to an HTTPS server.
  required final pulumi.Input<int> tlsTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access':
          pulumi.Input.mapInputValue<
            GetZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequestAccess,
            Map<String, dynamic>
          >(access, (value) => value.toMap()),
      'caPool': caPool,
      'connectTimeout': connectTimeout,
      'disableChunkedEncoding': disableChunkedEncoding,
      'http2Origin': http2Origin,
      'httpHostHeader': httpHostHeader,
      'keepAliveConnections': keepAliveConnections,
      'keepAliveTimeout': keepAliveTimeout,
      'matchSnItoHost': matchSnItoHost,
      'noHappyEyeballs': noHappyEyeballs,
      'noTlsVerify': noTlsVerify,
      'originServerName': originServerName,
      'proxyType': proxyType,
      'tcpKeepAlive': tcpKeepAlive,
      'tlsTimeout': tlsTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeObjectInput(
        map['access'],
        GetZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequestAccess
            .fromMap,
      ),
      caPool: pulumi.decodeInput(map['caPool'], pulumi.decodeString),
      connectTimeout: pulumi.decodeInput(
        map['connectTimeout'],
        pulumi.decodeInt,
      ),
      disableChunkedEncoding: pulumi.decodeInput(
        map['disableChunkedEncoding'],
        pulumi.decodeBool,
      ),
      http2Origin: pulumi.decodeInput(map['http2Origin'], pulumi.decodeBool),
      httpHostHeader: pulumi.decodeInput(
        map['httpHostHeader'],
        pulumi.decodeString,
      ),
      keepAliveConnections: pulumi.decodeInput(
        map['keepAliveConnections'],
        pulumi.decodeInt,
      ),
      keepAliveTimeout: pulumi.decodeInput(
        map['keepAliveTimeout'],
        pulumi.decodeInt,
      ),
      matchSnItoHost: pulumi.decodeInput(
        map['matchSnItoHost'],
        pulumi.decodeBool,
      ),
      noHappyEyeballs: pulumi.decodeInput(
        map['noHappyEyeballs'],
        pulumi.decodeBool,
      ),
      noTlsVerify: pulumi.decodeInput(map['noTlsVerify'], pulumi.decodeBool),
      originServerName: pulumi.decodeInput(
        map['originServerName'],
        pulumi.decodeString,
      ),
      proxyType: pulumi.decodeInput(map['proxyType'], pulumi.decodeString),
      tcpKeepAlive: pulumi.decodeInput(map['tcpKeepAlive'], pulumi.decodeInt),
      tlsTimeout: pulumi.decodeInput(map['tlsTimeout'], pulumi.decodeInt),
    );
  }
}
