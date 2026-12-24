// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_attributes.dart';
import 'workload_workload_property.dart';
import 'workload_workload_reference.dart';

/// Input properties used for looking up and filtering Workload resources.
class const WorkloadState({
  /// Part of `parent`.  Full resource name of a parent Application. Example: projects/{HOST_PROJECT_ID}/locations/{LOCATION}/applications/{APPLICATION_ID}
  final pulumi.Input<String?>? applicationId,

  /// Consumer provided attributes.
  /// Structure is documented below.
  final pulumi.Input<WorkloadAttributes?>? attributes,

  /// Output only. Create time.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-defined description of a Workload.
  final pulumi.Input<String?>? description,

  /// Immutable. The resource name of the original discovered workload.
  final pulumi.Input<String?>? discoveredWorkload,

  /// User-defined name for the Workload.
  final pulumi.Input<String?>? displayName,

  /// Part of `parent`.  Full resource name of a parent Application. Example: projects/{HOST_PROJECT_ID}/locations/{LOCATION}/applications/{APPLICATION_ID}
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the Workload. Format:"projects/{host-project-id}/locations/{location}/applications/{application-id}/workloads/{workload-id}"
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Output only. Workload state. Possible values:  STATE_UNSPECIFIED CREATING ACTIVE DELETING DETACHED
  final pulumi.Input<String?>? state,

  /// Output only. A universally unique identifier (UUID) for the `Workload` in the UUID4 format.
  final pulumi.Input<String?>? uid,

  /// Output only. Update time.
  final pulumi.Input<String?>? updateTime,

  /// The Workload identifier.
  final pulumi.Input<String?>? workloadId,

  /// Properties of an underlying compute resource represented by the Workload.
  /// Structure is documented below.
  final pulumi.Input<List<WorkloadWorkloadProperty>?>? workloadProperties,

  /// Reference of an underlying compute resource represented by the Workload.
  /// Structure is documented below.
  final pulumi.Input<List<WorkloadWorkloadReference>?>? workloadReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'discoveredWorkload': ?discoveredWorkload,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'workloadId': ?workloadId,
      'workloadProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkloadWorkloadProperty>,
            List<Map<String, dynamic>>
          >(
            workloadProperties,
            (value) =>
                pulumi.Input.encodeList<
                  WorkloadWorkloadProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workloadReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkloadWorkloadReference>,
            List<Map<String, dynamic>>
          >(
            workloadReferences,
            (value) =>
                pulumi.Input.encodeList<
                  WorkloadWorkloadReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        WorkloadAttributes.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      discoveredWorkload: pulumi.decodeOptionalInput(
        map['discoveredWorkload'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      workloadId: pulumi.decodeOptionalInput(
        map['workloadId'],
        pulumi.decodeString,
      ),
      workloadProperties: pulumi.decodeOptionalInput(
        map['workloadProperties'],
        (value) =>
            pulumi.decodeObjectList(value, WorkloadWorkloadProperty.fromMap),
      ),
      workloadReferences: pulumi.decodeOptionalInput(
        map['workloadReferences'],
        (value) =>
            pulumi.decodeObjectList(value, WorkloadWorkloadReference.fromMap),
      ),
    );
  }
}
