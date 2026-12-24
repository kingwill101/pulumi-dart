import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_document.dart';

/// {@template pulumi_elasticsearch_domain_policy_domain_policy_args_doc}
/// The set of arguments for DomainPolicy.
/// {@endtemplate}
/// {@macro pulumi_elasticsearch_domain_policy_domain_policy_args_doc}
class const DomainPolicyArgs({
  /// IAM policy document specifying the access policies for the domain
  required final pulumi.Input<dynamic> accessPolicies,

  /// Name of the domain.
  required final pulumi.Input<String> domainName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  /// Typed view of [accessPolicies].
  pulumi.Output<pulumi.Union<String, PolicyDocument>> get accessPoliciesValue =>
      accessPolicies.toOutput().apply<pulumi.Union<String, PolicyDocument>>(
        (value) => switch (value) {
          String item => pulumi.Union<String, PolicyDocument>.fromT0(item),
          PolicyDocument item => pulumi.Union<String, PolicyDocument>.fromT1(
            item,
          ),
          Map item => pulumi.Union<String, PolicyDocument>.fromT1(
            pulumi.decodeObject(item, PolicyDocument.fromMap),
          ),
          _ => throw FormatException('Invalid value for accessPolicies'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies': accessPolicies,
      'domainName': domainName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeInput(
        map['accessPolicies'],
        (value) => value,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
