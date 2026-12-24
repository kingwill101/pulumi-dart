// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_saml_options_saml_options.dart';

/// {@template pulumi_elasticsearch_domain_saml_options_domain_saml_options_args_doc}
/// The set of arguments for DomainSamlOptions.
/// {@endtemplate}
/// {@macro pulumi_elasticsearch_domain_saml_options_domain_saml_options_args_doc}
class const DomainSamlOptionsArgs({
  /// Name of the domain.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> domainName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The SAML authentication options for an AWS Elasticsearch Domain.
  final pulumi.Input<DomainSamlOptionsSamlOptions?>? samlOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'region': ?region,
      'samlOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainSamlOptionsSamlOptions,
            Map<String, dynamic>
          >(samlOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      samlOptions: pulumi.decodeOptionalObjectInput(
        map['samlOptions'],
        DomainSamlOptionsSamlOptions.fromMap,
      ),
    );
  }
}
