// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_domain_name_access_association_domain_name_access_association_args_doc}
/// The set of arguments for DomainNameAccessAssociation.
/// {@endtemplate}
/// {@macro pulumi_apigateway_domain_name_access_association_domain_name_access_association_args_doc}
class const DomainNameAccessAssociationArgs({
  /// Identifier of the domain name access association source. For a `VPCE`, the value is the VPC endpoint ID.
  required final pulumi.Input<String> accessAssociationSource,

  /// Type of the domain name access association source. Valid values are `VPCE`.
  required final pulumi.Input<String> accessAssociationSourceType,

  /// ARN of the domain name.
  required final pulumi.Input<String> domainNameArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessAssociationSource': accessAssociationSource,
      'accessAssociationSourceType': accessAssociationSourceType,
      'domainNameArn': domainNameArn,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessAssociationSource: pulumi.decodeInput(
        map['accessAssociationSource'],
        pulumi.decodeString,
      ),
      accessAssociationSourceType: pulumi.decodeInput(
        map['accessAssociationSourceType'],
        pulumi.decodeString,
      ),
      domainNameArn: pulumi.decodeInput(
        map['domainNameArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
