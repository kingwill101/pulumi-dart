// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_bucket_cdn_policy.dart';
import 'get_backend_bucket_param.dart';

/// Result data returned by getBackendBucket.
class const GetBackendBucketResult({
  final String? bucketName,
  final List<GetBackendBucketCdnPolicy>? cdnPolicies,
  final String? compressionMode,
  final String? creationTimestamp,
  final List<String>? customResponseHeaders,
  final String? deletionPolicy,
  final String? description,
  final String? edgeSecurityPolicy,
  final bool? enableCdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? loadBalancingScheme,
  final String? name,
  final List<GetBackendBucketParam>? params,
  final String? project,
  final String? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'cdnPolicies': ?switch (cdnPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendBucketCdnPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'compressionMode': ?compressionMode,
      'creationTimestamp': ?creationTimestamp,
      'customResponseHeaders': ?customResponseHeaders,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'edgeSecurityPolicy': ?edgeSecurityPolicy,
      'enableCdn': ?enableCdn,
      'id': ?id,
      'loadBalancingScheme': ?loadBalancingScheme,
      'name': ?name,
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBackendBucketParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      cdnPolicies: pulumi.decodeOptional(
        map['cdnPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackendBucketCdnPolicy.fromMap),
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
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancingScheme: pulumi.decodeOptional(
        map['loadBalancingScheme'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptional(
        map['params'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackendBucketParam.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
