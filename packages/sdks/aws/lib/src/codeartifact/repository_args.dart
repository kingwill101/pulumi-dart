// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_external_connections.dart';
import 'repository_upstream.dart';

/// {@template pulumi_codeartifact_repository_repository_args_doc}
/// The set of arguments for Repository.
/// {@endtemplate}
/// {@macro pulumi_codeartifact_repository_repository_args_doc}
class const RepositoryArgs({
  /// The description of the repository.
  final pulumi.Input<String?>? description,

  /// The domain that contains the created repository.
  required final pulumi.Input<String> domain,

  /// The account number of the AWS account that owns the domain.
  final pulumi.Input<String?>? domainOwner,

  /// An array of external connections associated with the repository. Only one external connection can be set per repository. see External Connections.
  final pulumi.Input<RepositoryExternalConnections?>? externalConnections,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the repository to create.
  required final pulumi.Input<String> repository,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of upstream repositories to associate with the repository. The order of the upstream repositories in the list determines their priority order when AWS CodeArtifact looks for a requested package version. see Upstream
  final pulumi.Input<List<RepositoryUpstream>?>? upstreams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'domain': domain,
      'domainOwner': ?domainOwner,
      'externalConnections':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryExternalConnections,
            Map<String, dynamic>
          >(externalConnections, (value) => value.toMap()),
      'region': ?region,
      'repository': repository,
      'tags': ?tags,
      'upstreams':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryUpstream>,
            List<Map<String, dynamic>>
          >(
            upstreams,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryUpstream,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      domainOwner: pulumi.decodeOptionalInput(
        map['domainOwner'],
        pulumi.decodeString,
      ),
      externalConnections: pulumi.decodeOptionalObjectInput(
        map['externalConnections'],
        RepositoryExternalConnections.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upstreams: pulumi.decodeOptionalInput(
        map['upstreams'],
        (value) => pulumi.decodeObjectList(value, RepositoryUpstream.fromMap),
      ),
    );
  }
}
