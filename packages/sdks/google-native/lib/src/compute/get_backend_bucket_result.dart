// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_bucket_cdn_policy_response.dart';

/// Result data returned by getBackendBucket.
class const GetBackendBucketResult({
  /// Cloud Storage bucket name.
  final String? bucketName,

  /// Cloud CDN configuration for this BackendBucket.
  final BackendBucketCdnPolicyResponse? cdnPolicy,

  /// Compress text responses using Brotli or gzip compression, based on the client's Accept-Encoding header.
  final String? compressionMode,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// Headers that the Application Load Balancer should add to proxied responses.
  final List<String>? customResponseHeaders,

  /// An optional textual description of the resource; provided by the client when the resource is created.
  final String? description,

  /// The resource URL for the edge security policy associated with this backend bucket.
  final String? edgeSecurityPolicy,

  /// If true, enable Cloud CDN for this BackendBucket.
  final bool? enableCdn,

  /// Type of the resource.
  final String? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'cdnPolicy': ?cdnPolicy?.toMap(),
      'compressionMode': ?compressionMode,
      'creationTimestamp': ?creationTimestamp,
      'customResponseHeaders': ?customResponseHeaders,
      'description': ?description,
      'edgeSecurityPolicy': ?edgeSecurityPolicy,
      'enableCdn': ?enableCdn,
      'kind': ?kind,
      'name': ?name,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      cdnPolicy: pulumi.decodeNullableObject(
        map['cdnPolicy'],
        BackendBucketCdnPolicyResponse.fromMap,
      ),
      compressionMode: pulumi.decodeOptional(
        map['compressionMode'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      customResponseHeaders: pulumi.decodeOptional(
        map['customResponseHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      edgeSecurityPolicy: pulumi.decodeOptional(
        map['edgeSecurityPolicy'],
        pulumi.decodeString,
      ),
      enableCdn: pulumi.decodeOptional(map['enableCdn'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
    );
  }
}
