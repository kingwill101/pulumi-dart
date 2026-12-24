// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_access_authorized_dataset.dart';
import 'dataset_access_condition.dart';
import 'dataset_access_routine.dart';
import 'dataset_access_view.dart';

/// Input properties used for looking up and filtering DatasetAccess resources.
class const DatasetAccessState({
  /// If true, represents that that the iamMember in the config was translated to a different member type by the API, and is stored in state as a different member type
  final pulumi.Input<bool?>? apiUpdatedMember,

  /// Grants all resources of particular types in a particular dataset read access to the current dataset.
  /// Structure is documented below.
  final pulumi.Input<DatasetAccessAuthorizedDataset?>? authorizedDataset,

  /// Condition for the binding. If CEL expression in this field is true, this
  /// access binding will be considered.
  /// Structure is documented below.
  final pulumi.Input<DatasetAccessCondition?>? condition,

  /// A unique ID for this dataset, without the project name. The ID
  /// must contain only letters (a-z, A-Z), numbers (0-9), or
  /// underscores (_). The maximum length is 1,024 characters.
  final pulumi.Input<String?>? datasetId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A domain to grant access to. Any users signed in with the
  /// domain specified will be granted the specified access
  final pulumi.Input<String?>? domain,

  /// An email address of a Google Group to grant access to.
  final pulumi.Input<String?>? groupByEmail,

  /// Some other type of member that appears in the IAM Policy but isn't a user,
  /// group, domain, or special group. For example: `allUsers`
  final pulumi.Input<String?>? iamMember,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Describes the rights granted to the user specified by the other
  /// member of the access object. Basic, predefined, and custom roles are
  /// supported. Predefined roles that have equivalent basic roles are
  /// swapped by the API to their basic counterparts, and will show a diff
  /// post-create. See
  /// [official docs](https://cloud.google.com/bigquery/docs/access-control).
  final pulumi.Input<String?>? role,

  /// A routine from a different dataset to grant access to. Queries
  /// executed against that routine will have read access to tables in
  /// this dataset. The role field is not required when this field is
  /// set. If that routine is updated by any user, access to the routine
  /// needs to be granted again via an update operation.
  /// Structure is documented below.
  final pulumi.Input<DatasetAccessRoutine?>? routine,

  /// A special group to grant access to. Possible values include:
  /// * `projectOwners`: Owners of the enclosing project.
  /// * `projectReaders`: Readers of the enclosing project.
  /// * `projectWriters`: Writers of the enclosing project.
  /// * `allAuthenticatedUsers`: All authenticated BigQuery users.
  final pulumi.Input<String?>? specialGroup,

  /// An email address of a user to grant access to. For example:
  /// fred@example.com
  final pulumi.Input<String?>? userByEmail,

  /// A view from a different dataset to grant access to. Queries
  /// executed against that view will have read access to tables in
  /// this dataset. The role field is not required when this field is
  /// set. If that view is updated by any user, access to the view
  /// needs to be granted again via an update operation.
  /// Structure is documented below.
  final pulumi.Input<DatasetAccessView?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiUpdatedMember': ?apiUpdatedMember,
      'authorizedDataset':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetAccessAuthorizedDataset,
            Map<String, dynamic>
          >(authorizedDataset, (value) => value.toMap()),
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetAccessCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'datasetId': ?datasetId,
      'deletionPolicy': ?deletionPolicy,
      'domain': ?domain,
      'groupByEmail': ?groupByEmail,
      'iamMember': ?iamMember,
      'project': ?project,
      'role': ?role,
      'routine':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetAccessRoutine,
            Map<String, dynamic>
          >(routine, (value) => value.toMap()),
      'specialGroup': ?specialGroup,
      'userByEmail': ?userByEmail,
      'view':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetAccessView,
            Map<String, dynamic>
          >(view, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiUpdatedMember: pulumi.decodeOptionalInput(
        map['apiUpdatedMember'],
        pulumi.decodeBool,
      ),
      authorizedDataset: pulumi.decodeOptionalObjectInput(
        map['authorizedDataset'],
        DatasetAccessAuthorizedDataset.fromMap,
      ),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        DatasetAccessCondition.fromMap,
      ),
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      groupByEmail: pulumi.decodeOptionalInput(
        map['groupByEmail'],
        pulumi.decodeString,
      ),
      iamMember: pulumi.decodeOptionalInput(
        map['iamMember'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      routine: pulumi.decodeOptionalObjectInput(
        map['routine'],
        DatasetAccessRoutine.fromMap,
      ),
      specialGroup: pulumi.decodeOptionalInput(
        map['specialGroup'],
        pulumi.decodeString,
      ),
      userByEmail: pulumi.decodeOptionalInput(
        map['userByEmail'],
        pulumi.decodeString,
      ),
      view: pulumi.decodeOptionalObjectInput(
        map['view'],
        DatasetAccessView.fromMap,
      ),
    );
  }
}
