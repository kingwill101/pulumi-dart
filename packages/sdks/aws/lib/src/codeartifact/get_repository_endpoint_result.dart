// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRepositoryEndpoint.
class const GetRepositoryEndpointResult({
  final String? domain,
  final String? domainOwner,
  final String? format,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? repository,

  /// URL of the returned endpoint.
  final String? repositoryEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'domainOwner': ?domainOwner,
      'format': ?format,
      'id': ?id,
      'region': ?region,
      'repository': ?repository,
      'repositoryEndpoint': ?repositoryEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      domainOwner: pulumi.decodeOptional(
        map['domainOwner'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      repository: pulumi.decodeOptional(map['repository'], pulumi.decodeString),
      repositoryEndpoint: pulumi.decodeOptional(
        map['repositoryEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
