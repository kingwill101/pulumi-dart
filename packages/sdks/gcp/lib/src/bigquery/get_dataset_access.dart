// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dataset_access_condition.dart';
import 'get_dataset_access_dataset.dart';
import 'get_dataset_access_routine.dart';
import 'get_dataset_access_view.dart';

class const GetDatasetAccess({
  /// Condition for the binding. If CEL expression in this field is true, this
  /// access binding will be considered.
  required final pulumi.Input<List<GetDatasetAccessCondition>> conditions,

  /// Grants all resources of particular types in a particular dataset read access to the current dataset.
  required final pulumi.Input<List<GetDatasetAccessDataset>> datasets,

  /// A domain to grant access to. Any users signed in with the
  /// domain specified will be granted the specified access
  required final pulumi.Input<String> domain,

  /// An email address of a Google Group to grant access to.
  required final pulumi.Input<String> groupByEmail,

  /// Some other type of member that appears in the IAM Policy but isn't a user,
  /// group, domain, or special group. For example: 'allUsers'
  required final pulumi.Input<String> iamMember,

  /// Describes the rights granted to the user specified by the other
  /// member of the access object. Basic, predefined, and custom roles
  /// are supported. Predefined roles that have equivalent basic roles
  /// are swapped by the API to their basic counterparts. See
  /// [official docs](https://cloud.google.com/bigquery/docs/access-control).
  required final pulumi.Input<String> role,

  /// A routine from a different dataset to grant access to. Queries
  /// executed against that routine will have read access to tables in
  /// this dataset. The role field is not required when this field is
  /// set. If that routine is updated by any user, access to the routine
  /// needs to be granted again via an update operation.
  required final pulumi.Input<List<GetDatasetAccessRoutine>> routines,

  /// A special group to grant access to. Possible values include:
  /// * 'projectOwners': Owners of the enclosing project.
  /// * 'projectReaders': Readers of the enclosing project.
  /// * 'projectWriters': Writers of the enclosing project.
  /// * 'allAuthenticatedUsers': All authenticated BigQuery users.
  required final pulumi.Input<String> specialGroup,

  /// An email address of a user to grant access to. For example:
  /// fred@example.com
  required final pulumi.Input<String> userByEmail,

  /// A view from a different dataset to grant access to. Queries
  /// executed against that view will have read access to tables in
  /// this dataset. The role field is not required when this field is
  /// set. If that view is updated by any user, access to the view
  /// needs to be granted again via an update operation.
  required final pulumi.Input<List<GetDatasetAccessView>> views,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<GetDatasetAccessCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatasetAccessCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'datasets':
          pulumi.Input.mapInputValue<
            List<GetDatasetAccessDataset>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatasetAccessDataset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domain': domain,
      'groupByEmail': groupByEmail,
      'iamMember': iamMember,
      'role': role,
      'routines':
          pulumi.Input.mapInputValue<
            List<GetDatasetAccessRoutine>,
            List<Map<String, dynamic>>
          >(
            routines,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatasetAccessRoutine,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'specialGroup': specialGroup,
      'userByEmail': userByEmail,
      'views':
          pulumi.Input.mapInputValue<
            List<GetDatasetAccessView>,
            List<Map<String, dynamic>>
          >(
            views,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatasetAccessView,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatasetAccessCondition.fromMap),
      ),
      datasets: pulumi.decodeInput(
        map['datasets'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatasetAccessDataset.fromMap),
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      groupByEmail: pulumi.decodeInput(
        map['groupByEmail'],
        pulumi.decodeString,
      ),
      iamMember: pulumi.decodeInput(map['iamMember'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      routines: pulumi.decodeInput(
        map['routines'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatasetAccessRoutine.fromMap),
      ),
      specialGroup: pulumi.decodeInput(
        map['specialGroup'],
        pulumi.decodeString,
      ),
      userByEmail: pulumi.decodeInput(map['userByEmail'], pulumi.decodeString),
      views: pulumi.decodeInput(
        map['views'],
        (value) => pulumi.decodeObjectList(value, GetDatasetAccessView.fromMap),
      ),
    );
  }
}
