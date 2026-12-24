// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceServiceConnectConfigurationAccessLogConfiguration({
  /// Format for Service Connect access log output. Valid values: `TEXT`, `JSON`. See [AWS documentation](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect-envoy-access-logs.html) for format details.
  required final pulumi.Input<String> format,

  /// Whether to include query parameters in Service Connect access logs. Valid values: `ENABLED`, `DISABLED`. Default: `DISABLED`. Query parameters may contain sensitive information.
  ///
  /// &gt; **NOTE:** Access logs are delivered to the destination log group specified in the `logConfiguration` block. You must configure `logConfiguration` to enable access logs.
  ///
  /// &gt; **SECURITY WARNING:** When `includeQueryParameters` is set to `ENABLED`, query parameters (which may contain sensitive data such as request IDs, tokens, or session identifiers) will be included in access logs.
  final pulumi.Input<String?>? includeQueryParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': format,
      'includeQueryParameters': ?includeQueryParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      includeQueryParameters: pulumi.decodeOptionalInput(
        map['includeQueryParameters'],
        pulumi.decodeString,
      ),
    );
  }
}
