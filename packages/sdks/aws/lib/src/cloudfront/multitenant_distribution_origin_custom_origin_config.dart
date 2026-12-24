// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_origin_custom_origin_config_origin_mtls_config.dart';

class const MultitenantDistributionOriginCustomOriginConfig({
  /// HTTP port the custom origin listens on.
  required final pulumi.Input<int> httpPort,

  /// HTTPS port the custom origin listens on.
  required final pulumi.Input<int> httpsPort,

  /// Type of IP addresses used by your origins. Valid values are `ipv4` and `dualstack`.
  final pulumi.Input<String?>? ipAddressType,

  /// Custom keep-alive timeout, in seconds. Default: 5.
  final pulumi.Input<int?>? originKeepaliveTimeout,

  /// Origin mTLS configuration for mutual TLS authentication between CloudFront and your origin. See Origin mTLS Config below.
  final pulumi.Input<
    MultitenantDistributionOriginCustomOriginConfigOriginMtlsConfig?
  >?
  originMtlsConfig,

  /// Origin protocol policy to apply to your origin. Valid values are `http-only`, `https-only`, and `match-viewer`.
  required final pulumi.Input<String> originProtocolPolicy,

  /// Custom read timeout, in seconds. Default: 30.
  final pulumi.Input<int?>? originReadTimeout,

  /// List of SSL/TLS protocols that you want CloudFront to use when communicating with your origin over HTTPS.
  required final pulumi.Input<List<String>> originSslProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpPort': httpPort,
      'httpsPort': httpsPort,
      'ipAddressType': ?ipAddressType,
      'originKeepaliveTimeout': ?originKeepaliveTimeout,
      'originMtlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MultitenantDistributionOriginCustomOriginConfigOriginMtlsConfig,
            Map<String, dynamic>
          >(originMtlsConfig, (value) => value.toMap()),
      'originProtocolPolicy': originProtocolPolicy,
      'originReadTimeout': ?originReadTimeout,
      'originSslProtocols': originSslProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpPort: pulumi.decodeInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeInput(map['httpsPort'], pulumi.decodeInt),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      originKeepaliveTimeout: pulumi.decodeOptionalInput(
        map['originKeepaliveTimeout'],
        pulumi.decodeInt,
      ),
      originMtlsConfig: pulumi.decodeOptionalObjectInput(
        map['originMtlsConfig'],
        MultitenantDistributionOriginCustomOriginConfigOriginMtlsConfig.fromMap,
      ),
      originProtocolPolicy: pulumi.decodeInput(
        map['originProtocolPolicy'],
        pulumi.decodeString,
      ),
      originReadTimeout: pulumi.decodeOptionalInput(
        map['originReadTimeout'],
        pulumi.decodeInt,
      ),
      originSslProtocols: pulumi.decodeInput(
        map['originSslProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
