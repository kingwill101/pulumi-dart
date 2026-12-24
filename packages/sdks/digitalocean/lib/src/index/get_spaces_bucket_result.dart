// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSpacesBucket.
class const GetSpacesBucketResult({
  /// The FQDN of the bucket (e.g. bucket-name.nyc3.digitaloceanspaces.com)
  final String? bucketDomainName,

  /// The FQDN of the bucket without the bucket name (e.g. nyc3.digitaloceanspaces.com)
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the Spaces bucket
  final String? name,

  /// The slug of the region where the bucket is stored.
  final String? region,

  /// The uniform resource name of the bucket
  final String? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketDomainName': ?bucketDomainName,
      'endpoint': ?endpoint,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketDomainName: pulumi.decodeOptional(
        map['bucketDomainName'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
    );
  }
}
