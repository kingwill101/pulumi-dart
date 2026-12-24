// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_configuration_authorizer_config.dart';
import 'domain_configuration_tls_config.dart';

/// Input properties used for looking up and filtering DomainConfiguration resources.
class const DomainConfigurationState({
  /// An enumerated string that speciﬁes the application-layer protocol. Valid values are `SECURE_MQTT`, `MQTT_WSS`, `HTTPS` or `DEFAULT`.
  final pulumi.Input<String?>? applicationProtocol,

  /// The ARN of the domain configuration.
  final pulumi.Input<String?>? arn,

  /// An enumerated string that speciﬁes the authentication type. Valid values are `CUSTOM_AUTH_X509`, `CUSTOM_AUTH`, `AWS_X509`, `AWS_SIGV4` or `DEFAULT`.
  final pulumi.Input<String?>? authenticationType,

  /// An object that specifies the authorization service for a domain. See the `authorizerConfig` Block below for details.
  final pulumi.Input<DomainConfigurationAuthorizerConfig?>? authorizerConfig,

  /// Fully-qualified domain name.
  final pulumi.Input<String?>? domainName,

  /// The type of the domain.
  final pulumi.Input<String?>? domainType,

  /// The name of the domain configuration. This value must be unique to a region.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARNs of the certificates that IoT passes to the device during the TLS handshake. Currently you can specify only one certificate ARN. This value is not required for Amazon Web Services-managed domains. When using a custom `domainName`, the cert must include it.
  final pulumi.Input<List<String>?>? serverCertificateArns,

  /// The type of service delivered by the endpoint. Note: Amazon Web Services IoT Core currently supports only the `DATA` service type.
  final pulumi.Input<String?>? serviceType,

  /// The status to which the domain configuration should be set. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to this resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// An object that specifies the TLS configuration for a domain. See the `tlsConfig` Block below for details.
  final pulumi.Input<DomainConfigurationTlsConfig?>? tlsConfig,

  /// The certificate used to validate the server certificate and prove domain name ownership. This certificate must be signed by a public certificate authority. This value is not required for Amazon Web Services-managed domains.
  final pulumi.Input<String?>? validationCertificateArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationProtocol': ?applicationProtocol,
      'arn': ?arn,
      'authenticationType': ?authenticationType,
      'authorizerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainConfigurationAuthorizerConfig,
            Map<String, dynamic>
          >(authorizerConfig, (value) => value.toMap()),
      'domainName': ?domainName,
      'domainType': ?domainType,
      'name': ?name,
      'region': ?region,
      'serverCertificateArns': ?serverCertificateArns,
      'serviceType': ?serviceType,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainConfigurationTlsConfig,
            Map<String, dynamic>
          >(tlsConfig, (value) => value.toMap()),
      'validationCertificateArn': ?validationCertificateArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationProtocol: pulumi.decodeOptionalInput(
        map['applicationProtocol'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      authorizerConfig: pulumi.decodeOptionalObjectInput(
        map['authorizerConfig'],
        DomainConfigurationAuthorizerConfig.fromMap,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainType: pulumi.decodeOptionalInput(
        map['domainType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverCertificateArns: pulumi.decodeOptionalInput(
        map['serverCertificateArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceType: pulumi.decodeOptionalInput(
        map['serviceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tlsConfig: pulumi.decodeOptionalObjectInput(
        map['tlsConfig'],
        DomainConfigurationTlsConfig.fromMap,
      ),
      validationCertificateArn: pulumi.decodeOptionalInput(
        map['validationCertificateArn'],
        pulumi.decodeString,
      ),
    );
  }
}
