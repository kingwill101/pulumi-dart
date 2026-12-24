// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response_compute_beta.dart';
import 'instance_group_manager_resize_request_status_response_compute_beta.dart';

/// Result data returned by getInstanceGroupManagerResizeRequest.
class const GetInstanceGroupManagerResizeRequestComputeBetaResult({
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

  /// Requested run duration for instances that will be created by this request. At the end of the run duration instance will be deleted.
  final DurationResponseComputeBeta? requestedRunDuration,

  /// The number of instances to be created by this resize request. The group's target size will be increased by this number.
  final int? resizeBy,

  /// The URL for this resize request. The server defines this URL.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// [Output only] Current state of the request.
  final String? state,

  /// [Output only] Status of the request.
  final InstanceGroupManagerResizeRequestStatusResponseComputeBeta? status,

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
      requestedRunDuration: pulumi.decodeNullableObject(
        map['requestedRunDuration'],
        DurationResponseComputeBeta.fromMap,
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
        InstanceGroupManagerResizeRequestStatusResponseComputeBeta.fromMap,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
