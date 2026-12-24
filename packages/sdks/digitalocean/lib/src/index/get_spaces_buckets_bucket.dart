// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpacesBucketsBucket({
  /// The FQDN of the bucket (e.g. bucket-name.nyc3.digitaloceanspaces.com)
  required final pulumi.Input<String> bucketDomainName,

  /// The FQDN of the bucket without the bucket name (e.g. nyc3.digitaloceanspaces.com)
  required final pulumi.Input<String> endpoint,

  /// The name of the Spaces bucket
  required final pulumi.Input<String> name,

  /// The slug of the region where the bucket is stored.
  required final pulumi.Input<String> region,

  /// The uniform resource name of the bucket
  required final pulumi.Input<String> urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketDomainName': bucketDomainName,
      'endpoint': endpoint,
      'name': name,
      'region': region,
      'urn': urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketDomainName: pulumi.decodeInput(
        map['bucketDomainName'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      urn: pulumi.decodeInput(map['urn'], pulumi.decodeString),
    );
  }
}
