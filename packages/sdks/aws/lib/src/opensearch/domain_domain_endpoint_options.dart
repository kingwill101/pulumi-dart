// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDomainEndpointOptions({
  /// Fully qualified domain for your custom endpoint.
  final pulumi.Input<String?>? customEndpoint,

  /// ACM certificate ARN for your custom endpoint.
  final pulumi.Input<String?>? customEndpointCertificateArn,

  /// Whether to enable custom endpoint for the OpenSearch domain.
  final pulumi.Input<bool?>? customEndpointEnabled,

  /// Whether or not to require HTTPS. Defaults to `true`.
  final pulumi.Input<bool?>? enforceHttps,

  /// Name of the TLS security policy that needs to be applied to the HTTPS endpoint. For valid values, refer to the [AWS documentation](https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_DomainEndpointOptions.html#opensearchservice-Type-DomainEndpointOptions-TLSSecurityPolicy). Pulumi will only perform drift detection if a configuration value is provided.
  final pulumi.Input<String?>? tlsSecurityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customEndpoint': ?customEndpoint,
      'customEndpointCertificateArn': ?customEndpointCertificateArn,
      'customEndpointEnabled': ?customEndpointEnabled,
      'enforceHttps': ?enforceHttps,
      'tlsSecurityPolicy': ?tlsSecurityPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customEndpoint: pulumi.decodeOptionalInput(
        map['customEndpoint'],
        pulumi.decodeString,
      ),
      customEndpointCertificateArn: pulumi.decodeOptionalInput(
        map['customEndpointCertificateArn'],
        pulumi.decodeString,
      ),
      customEndpointEnabled: pulumi.decodeOptionalInput(
        map['customEndpointEnabled'],
        pulumi.decodeBool,
      ),
      enforceHttps: pulumi.decodeOptionalInput(
        map['enforceHttps'],
        pulumi.decodeBool,
      ),
      tlsSecurityPolicy: pulumi.decodeOptionalInput(
        map['tlsSecurityPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
