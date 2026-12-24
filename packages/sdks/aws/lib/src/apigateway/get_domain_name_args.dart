// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_get_domain_name_get_domain_name_args_doc}
/// Arguments for getDomainName.
/// {@endtemplate}
/// {@macro pulumi_apigateway_get_domain_name_get_domain_name_args_doc}
class const GetDomainNameArgs({
  /// Fully-qualified domain name to look up. If no domain name is found, an error will be returned.
  required final pulumi.Input<String> domainName,

  /// Identifier for the domain name resource. Supported only for private custom domain names.
  final pulumi.Input<String?>? domainNameId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of tags for the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'domainNameId': ?domainNameId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainNameId: pulumi.decodeOptionalInput(
        map['domainNameId'],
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
