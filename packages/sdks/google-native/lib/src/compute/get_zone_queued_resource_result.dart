// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bulk_insert_instance_resource_response.dart';
import 'queued_resource_status_response.dart';
import 'queuing_policy_response.dart';

/// Result data returned by getZoneQueuedResource.
class const GetZoneQueuedResourceResult({
  /// Specification of VM instances to create.
  final BulkInsertInstanceResourceResponse? bulkInsertInstanceResource,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Type of the resource. Always compute#queuedResource for QueuedResources.
  final String? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Queuing parameters for the requested capacity.
  final QueuingPolicyResponse? queuingPolicy,

  /// [Output only] Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// [Output only] High-level status of the request.
  final String? state,

  /// [Output only] Result of queuing and provisioning based on deferred capacity.
  final QueuedResourceStatusResponse? status,

  /// URL of the zone where the resource resides. Only applicable for zonal resources. You must specify this field as part of the HTTP request URL. It is not settable as a field in the request body.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bulkInsertInstanceResource': ?bulkInsertInstanceResource?.toMap(),
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'kind': ?kind,
      'name': ?name,
      'queuingPolicy': ?queuingPolicy?.toMap(),
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'state': ?state,
      'status': ?status?.toMap(),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bulkInsertInstanceResource: pulumi.decodeNullableObject(
        map['bulkInsertInstanceResource'],
        BulkInsertInstanceResourceResponse.fromMap,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      queuingPolicy: pulumi.decodeNullableObject(
        map['queuingPolicy'],
        QueuingPolicyResponse.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        QueuedResourceStatusResponse.fromMap,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
