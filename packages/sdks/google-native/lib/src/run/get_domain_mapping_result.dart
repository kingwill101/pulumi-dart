// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_mapping_spec_response.dart';
import 'domain_mapping_status_response.dart';
import 'object_meta_response.dart';

/// Result data returned by getDomainMapping.
class const GetDomainMappingResult({
  /// The API version for this call such as "domains.cloudrun.com/v1".
  final String? apiVersion,

  /// The kind of resource, in this case "DomainMapping".
  final String? kind,

  /// Metadata associated with this BuildTemplate.
  final ObjectMetaResponse? metadata,

  /// The spec for this DomainMapping.
  final DomainMappingSpecResponse? spec,

  /// The current status of the DomainMapping.
  final DomainMappingStatusResponse? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata': ?metadata?.toMap(),
      'spec': ?spec?.toMap(),
      'status': ?status?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptional(map['apiVersion'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        ObjectMetaResponse.fromMap,
      ),
      spec: pulumi.decodeNullableObject(
        map['spec'],
        DomainMappingSpecResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        DomainMappingStatusResponse.fromMap,
      ),
    );
  }
}
