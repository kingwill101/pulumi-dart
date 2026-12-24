// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_resize_request_requested_run_duration.dart';
import 'region_resize_request_status.dart';

/// Input properties used for looking up and filtering RegionResizeRequest resources.
class const RegionResizeRequestState({
  /// The creation timestamp for this resize request in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resize-request.
  final pulumi.Input<String?>? description,

  /// The reference of the regional instance group manager this ResizeRequest is a part of.
  final pulumi.Input<String?>? instanceGroupManager,

  /// The name of this resize request. The name must be 1-63 characters long, and comply with RFC1035.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The reference of the compute region scoping this request. If it is not provided, the provider region is used.
  final pulumi.Input<String?>? region,

  /// Requested run duration for instances that will be created by this request. At the end of the run duration instances will be deleted.
  /// Structure is documented below.
  final pulumi.Input<RegionResizeRequestRequestedRunDuration?>?
  requestedRunDuration,

  /// The number of instances to be created by this resize request. The group's target size will be increased by this number.
  final pulumi.Input<int?>? resizeBy,

  /// Current state of the request.
  final pulumi.Input<String?>? state,

  /// Status of the request.
  /// Structure is documented below.
  final pulumi.Input<List<RegionResizeRequestStatus>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'instanceGroupManager': ?instanceGroupManager,
      'name': ?name,
      'project': ?project,
      'region': ?region,
      'requestedRunDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RegionResizeRequestRequestedRunDuration,
            Map<String, dynamic>
          >(requestedRunDuration, (value) => value.toMap()),
      'resizeBy': ?resizeBy,
      'state': ?state,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionResizeRequestStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceGroupManager: pulumi.decodeOptionalInput(
        map['instanceGroupManager'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestedRunDuration: pulumi.decodeOptionalObjectInput(
        map['requestedRunDuration'],
        RegionResizeRequestRequestedRunDuration.fromMap,
      ),
      resizeBy: pulumi.decodeOptionalInput(map['resizeBy'], pulumi.decodeInt),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, RegionResizeRequestStatus.fromMap),
      ),
    );
  }
}
