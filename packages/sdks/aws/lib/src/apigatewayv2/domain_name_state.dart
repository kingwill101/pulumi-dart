// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_name_domain_name_configuration.dart';
import 'domain_name_mutual_tls_authentication.dart';

/// Input properties used for looking up and filtering DomainName resources.
class const DomainNameState({
  /// [API mapping selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-mapping-selection-expressions) for the domain name.
  final pulumi.Input<String?>? apiMappingSelectionExpression,

  /// ARN of the domain name.
  final pulumi.Input<String?>? arn,

  /// Domain name. Must be between 1 and 512 characters in length.
  final pulumi.Input<String?>? domainName,

  /// Domain name configuration. See below.
  final pulumi.Input<DomainNameDomainNameConfiguration?>?
  domainNameConfiguration,

  /// Mutual TLS authentication configuration for the domain name.
  final pulumi.Input<DomainNameMutualTlsAuthentication?>?
  mutualTlsAuthentication,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Mode to route traffic for the domain name. Valid values: `API_MAPPING_ONLY`, `ROUTING_RULE_ONLY`, `ROUTING_RULE_THEN_API_MAPPING`.
  final pulumi.Input<String?>? routingMode,

  /// Map of tags to assign to the domain name. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiMappingSelectionExpression': ?apiMappingSelectionExpression,
      'arn': ?arn,
      'domainName': ?domainName,
      'domainNameConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DomainNameDomainNameConfiguration,
            Map<String, dynamic>
          >(domainNameConfiguration, (value) => value.toMap()),
      'mutualTlsAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            DomainNameMutualTlsAuthentication,
            Map<String, dynamic>
          >(mutualTlsAuthentication, (value) => value.toMap()),
      'region': ?region,
      'routingMode': ?routingMode,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiMappingSelectionExpression: pulumi.decodeOptionalInput(
        map['apiMappingSelectionExpression'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainNameConfiguration: pulumi.decodeOptionalObjectInput(
        map['domainNameConfiguration'],
        DomainNameDomainNameConfiguration.fromMap,
      ),
      mutualTlsAuthentication: pulumi.decodeOptionalObjectInput(
        map['mutualTlsAuthentication'],
        DomainNameMutualTlsAuthentication.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingMode: pulumi.decodeOptionalInput(
        map['routingMode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
