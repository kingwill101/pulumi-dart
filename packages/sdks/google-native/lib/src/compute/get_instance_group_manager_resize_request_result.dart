// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response.dart';
import 'instance_group_manager_resize_request_status_response.dart';
import 'queuing_policy_response.dart';

/// Result data returned by getInstanceGroupManagerResizeRequest.
class const GetInstanceGroupManagerResizeRequestResult({
  /// The count of instances to create as part of this resize request.
  final int? count,

  /// The creation timestamp for this resize request in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource.
  final String? description,

  /// The resource type, which is always compute#instanceGroupManagerResizeRequest for resize requests.
  final String? kind,

  /// The name of this resize request. The name must be 1-63 characters long, and comply with RFC1035.
  final String? name,

  /// When set, defines queing parameters for the requested deferred capacity. When unset, the request starts provisioning immediately, or fails if immediate provisioning is not possible.
  final QueuingPolicyResponse? queuingPolicy,

  /// Requested run duration for instances that will be created by this request. At the end of the run duration instance will be deleted.
  final DurationResponse? requestedRunDuration,

  /// The number of instances to be created by this resize request. The group's target size will be increased by this number.
  final int? resizeBy,

  /// The URL for this resize request. The server defines this URL.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// [Output only] Current state of the request.
  final String? state,

  /// [Output only] Status of the request.
  final InstanceGroupManagerResizeRequestStatusResponse? status,

  /// The URL of a zone where the resize request is located. Populated only for zonal resize requests.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'kind': ?kind,
      'name': ?name,
      'queuingPolicy': ?queuingPolicy?.toMap(),
      'requestedRunDuration': ?requestedRunDuration?.toMap(),
      'resizeBy': ?resizeBy,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'state': ?state,
      'status': ?status?.toMap(),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptional(map['count'], pulumi.decodeInt),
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
      requestedRunDuration: pulumi.decodeNullableObject(
        map['requestedRunDuration'],
        DurationResponse.fromMap,
      ),
      resizeBy: pulumi.decodeOptional(map['resizeBy'], pulumi.decodeInt),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        InstanceGroupManagerResizeRequestStatusResponse.fromMap,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
