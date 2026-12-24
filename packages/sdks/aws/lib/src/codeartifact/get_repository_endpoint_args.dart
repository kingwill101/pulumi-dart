// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_codeartifact_get_repository_endpoint_get_repository_endpoint_args_doc}
/// Arguments for getRepositoryEndpoint.
/// {@endtemplate}
/// {@macro pulumi_codeartifact_get_repository_endpoint_get_repository_endpoint_args_doc}
class const GetRepositoryEndpointArgs({
  /// Name of the domain that contains the repository.
  required final pulumi.Input<String> domain,

  /// Account number of the AWS account that owns the domain.
  final pulumi.Input<String?>? domainOwner,

  /// Which endpoint of a repository to return. A repository has one endpoint for each package format: `npm`, `pypi`, `maven`, and `nuget`.
  required final pulumi.Input<String> format,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the repository.
  required final pulumi.Input<String> repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'domainOwner': ?domainOwner,
      'format': format,
      'region': ?region,
      'repository': repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      domainOwner: pulumi.decodeOptionalInput(
        map['domainOwner'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
    );
  }
}
