// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_access_scope_allowed_data_access_label.dart';
import 'data_access_scope_denied_data_access_label.dart';

/// {@template pulumi_chronicle_data_access_scope_data_access_scope_args_doc}
/// The set of arguments for DataAccessScope.
/// {@endtemplate}
/// {@macro pulumi_chronicle_data_access_scope_data_access_scope_args_doc}
class const DataAccessScopeArgs({
  /// Optional. Whether or not the scope allows all labels, allowAll and
  /// allowedDataAccessLabels are mutually exclusive and one of them must be
  /// present. deniedDataAccessLabels can still be used along with allow_all.
  /// When combined with denied_data_access_labels, access will be granted to all
  /// data that doesn't have labels mentioned in denied_data_access_labels. E.g.:
  /// A customer with scope with denied labels A and B and allowAll will be able
  /// to see all data except data labeled with A and data labeled with B and data
  /// with labels A and B.
  final pulumi.Input<bool?>? allowAll,

  /// The allowed labels for the scope. There has to be at
  /// least one label allowed for the scope to be valid.
  /// The logical operator for evaluation of the allowed labels is OR.
  /// Either allowAll or allowedDataAccessLabels needs to be provided.
  /// E.g.: A customer with scope with allowed labels A and B will be able
  /// to see data with labeled with A or B or (A and B).
  /// Structure is documented below.
  final pulumi.Input<List<DataAccessScopeAllowedDataAccessLabel>?>?
  allowedDataAccessLabels,

  /// Required. The user provided scope id which will become the last part of the name
  /// of the scope resource.
  /// Needs to be compliant with https://google.aip.dev/122
  required final pulumi.Input<String> dataAccessScopeId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. The denied labels for the scope.
  /// The logical operator for evaluation of the denied labels is AND.
  /// E.g.: A customer with scope with denied labels A and B won't be able
  /// to see data labeled with A and data labeled with B
  /// and data with labels A and B.
  /// Structure is documented below.
  final pulumi.Input<List<DataAccessScopeDeniedDataAccessLabel>?>?
  deniedDataAccessLabels,

  /// Optional. A description of the data access scope for a human reader.
  final pulumi.Input<String?>? description,

  /// The unique identifier for the Chronicle instance, which is the same as the customer ID.
  required final pulumi.Input<String> instance,

  /// The location of the resource. This is the geographical region where the Chronicle instance resides, such as "us" or "europe-west2".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAll': ?allowAll,
      'allowedDataAccessLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataAccessScopeAllowedDataAccessLabel>,
            List<Map<String, dynamic>>
          >(
            allowedDataAccessLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DataAccessScopeAllowedDataAccessLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataAccessScopeId': dataAccessScopeId,
      'deletionPolicy': ?deletionPolicy,
      'deniedDataAccessLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataAccessScopeDeniedDataAccessLabel>,
            List<Map<String, dynamic>>
          >(
            deniedDataAccessLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DataAccessScopeDeniedDataAccessLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'instance': instance,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAll: pulumi.decodeOptionalInput(map['allowAll'], pulumi.decodeBool),
      allowedDataAccessLabels: pulumi.decodeOptionalInput(
        map['allowedDataAccessLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAccessScopeAllowedDataAccessLabel.fromMap,
        ),
      ),
      dataAccessScopeId: pulumi.decodeInput(
        map['dataAccessScopeId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deniedDataAccessLabels: pulumi.decodeOptionalInput(
        map['deniedDataAccessLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAccessScopeDeniedDataAccessLabel.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
