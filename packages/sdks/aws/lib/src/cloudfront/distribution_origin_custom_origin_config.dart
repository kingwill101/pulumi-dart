// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_origin_custom_origin_config_origin_mtls_config.dart';

class const DistributionOriginCustomOriginConfig({
  /// HTTP port the custom origin listens on.
  required final pulumi.Input<int> httpPort,

  /// HTTPS port the custom origin listens on.
  required final pulumi.Input<int> httpsPort,

  /// IP protocol CloudFront uses when connecting to your origin. Valid values: `ipv4`, `ipv6`, `dualstack`.
  final pulumi.Input<String?>? ipAddressType,
  final pulumi.Input<int?>? originKeepaliveTimeout,

  /// The origin mTLS configuration for mutual TLS authentication between CloudFront and your origin.
  final pulumi.Input<DistributionOriginCustomOriginConfigOriginMtlsConfig?>?
  originMtlsConfig,

  /// Origin protocol policy to apply to your origin. One of `http-only`, `https-only`, or `match-viewer`.
  required final pulumi.Input<String> originProtocolPolicy,
  final pulumi.Input<int?>? originReadTimeout,

  /// List of SSL/TLS protocols that CloudFront can use when connecting to your origin over HTTPS. Valid values: `SSLv3`, `TLSv1`, `TLSv1.1`, `TLSv1.2`. For more information, see [Minimum Origin SSL Protocol](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/distribution-web-values-specify.html#DownloadDistValuesOriginSSLProtocols) in the Amazon CloudFront Developer Guide.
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
            DistributionOriginCustomOriginConfigOriginMtlsConfig,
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
        DistributionOriginCustomOriginConfigOriginMtlsConfig.fromMap,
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
