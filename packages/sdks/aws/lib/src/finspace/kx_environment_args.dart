// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kx_environment_custom_dns_configuration.dart';
import 'kx_environment_transit_gateway_configuration.dart';

/// {@template pulumi_finspace_kx_environment_kx_environment_args_doc}
/// The set of arguments for KxEnvironment.
/// {@endtemplate}
/// {@macro pulumi_finspace_kx_environment_kx_environment_args_doc}
class const KxEnvironmentArgs({
  /// List of DNS server name and server IP. This is used to set up Route-53 outbound resolvers. Defined below.
  final pulumi.Input<List<KxEnvironmentCustomDnsConfiguration>?>?
  customDnsConfigurations,

  /// Description for the KX environment.
  final pulumi.Input<String?>? description,

  /// KMS key ID to encrypt your data in the FinSpace environment.
  required final pulumi.Input<String> kmsKeyId,

  /// Name of the KX environment that you want to create.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Transit gateway and network configuration that is used to connect the KX environment to an internal network. Defined below.
  final pulumi.Input<KxEnvironmentTransitGatewayConfiguration?>?
  transitGatewayConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDnsConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxEnvironmentCustomDnsConfiguration>,
            List<Map<String, dynamic>>
          >(
            customDnsConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  KxEnvironmentCustomDnsConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'kmsKeyId': kmsKeyId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'transitGatewayConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KxEnvironmentTransitGatewayConfiguration,
            Map<String, dynamic>
          >(transitGatewayConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDnsConfigurations: pulumi.decodeOptionalInput(
        map['customDnsConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          KxEnvironmentCustomDnsConfiguration.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayConfiguration: pulumi.decodeOptionalObjectInput(
        map['transitGatewayConfiguration'],
        KxEnvironmentTransitGatewayConfiguration.fromMap,
      ),
    );
  }
}
