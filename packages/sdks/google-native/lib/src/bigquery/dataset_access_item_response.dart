// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_access_entry_response.dart';
import 'routine_reference_response.dart';
import 'table_reference_response.dart';

class const DatasetAccessItemResponse({
  /// [Pick one] A grant authorizing all resources of a particular type in a particular dataset access to this dataset. Only views are supported for now. The role field is not required when this field is set. If that dataset is deleted and re-created, its access needs to be granted again via an update operation.
  required final pulumi.Input<DatasetAccessEntryResponse> dataset,

  /// [Pick one] A domain to grant access to. Any users signed in with the domain specified will be granted the specified access. Example: "example.com". Maps to IAM policy member "domain:DOMAIN".
  required final pulumi.Input<String> domain,

  /// [Pick one] An email address of a Google Group to grant access to. Maps to IAM policy member "group:GROUP".
  required final pulumi.Input<String> groupByEmail,

  /// [Pick one] Some other type of member that appears in the IAM Policy but isn't a user, group, domain, or special group.
  required final pulumi.Input<String> iamMember,

  /// [Required] An IAM role ID that should be granted to the user, group, or domain specified in this access entry. The following legacy mappings will be applied: OWNER  roles/bigquery.dataOwner WRITER  roles/bigquery.dataEditor READER  roles/bigquery.dataViewer This field will accept any of the above formats, but will return only the legacy format. For example, if you set this field to "roles/bigquery.dataOwner", it will be returned back as "OWNER".
  required final pulumi.Input<String> role,

  /// [Pick one] A routine from a different dataset to grant access to. Queries executed against that routine will have read access to views/tables/routines in this dataset. Only UDF is supported for now. The role field is not required when this field is set. If that routine is updated by any user, access to the routine needs to be granted again via an update operation.
  required final pulumi.Input<RoutineReferenceResponse> routine,

  /// [Pick one] A special group to grant access to. Possible values include: projectOwners: Owners of the enclosing project. projectReaders: Readers of the enclosing project. projectWriters: Writers of the enclosing project. allAuthenticatedUsers: All authenticated BigQuery users. Maps to similarly-named IAM members.
  required final pulumi.Input<String> specialGroup,

  /// [Pick one] An email address of a user to grant access to. For example: fred@example.com. Maps to IAM policy member "user:EMAIL" or "serviceAccount:EMAIL".
  required final pulumi.Input<String> userByEmail,

  /// [Pick one] A view from a different dataset to grant access to. Queries executed against that view will have read access to tables in this dataset. The role field is not required when this field is set. If that view is updated by any user, access to the view needs to be granted again via an update operation.
  required final pulumi.Input<TableReferenceResponse> view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<
            DatasetAccessEntryResponse,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'domain': domain,
      'groupByEmail': groupByEmail,
      'iamMember': iamMember,
      'role': role,
      'routine':
          pulumi.Input.mapInputValue<
            RoutineReferenceResponse,
            Map<String, dynamic>
          >(routine, (value) => value.toMap()),
      'specialGroup': specialGroup,
      'userByEmail': userByEmail,
      'view':
          pulumi.Input.mapInputValue<
            TableReferenceResponse,
            Map<String, dynamic>
          >(view, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetAccessEntryResponse.fromMap,
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      groupByEmail: pulumi.decodeInput(
        map['groupByEmail'],
        pulumi.decodeString,
      ),
      iamMember: pulumi.decodeInput(map['iamMember'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      routine: pulumi.decodeObjectInput(
        map['routine'],
        RoutineReferenceResponse.fromMap,
      ),
      specialGroup: pulumi.decodeInput(
        map['specialGroup'],
        pulumi.decodeString,
      ),
      userByEmail: pulumi.decodeInput(map['userByEmail'], pulumi.decodeString),
      view: pulumi.decodeObjectInput(
        map['view'],
        TableReferenceResponse.fromMap,
      ),
    );
  }
}
