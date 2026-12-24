// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorized_view_subset_view.dart';

/// {@template pulumi_bigtable_authorized_view_authorized_view_args_doc}
/// The set of arguments for AuthorizedView.
/// {@endtemplate}
/// {@macro pulumi_bigtable_authorized_view_authorized_view_args_doc}
class const AuthorizedViewArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  ///
  /// -----
  final pulumi.Input<String?>? deletionPolicy,

  /// A field to make the table protected against data loss i.e. when set to PROTECTED, deleting the table, the column families in the table, and the instance containing the table would be prohibited.
  /// If not provided, currently deletion protection will be set to UNPROTECTED as it is the API default value. Note this field configs the deletion protection provided by the API in the backend, and should not be confused with Terraform-side deletion protection.
  final pulumi.Input<String?>? deletionProtection,

  /// The name of the Bigtable instance in which the authorized view belongs.
  required final pulumi.Input<String> instanceName,

  /// The name of the authorized view. Must be 1-50 characters and must only contain hyphens, underscores, periods, letters and numbers.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// An AuthorizedView permitting access to an explicit subset of a Table. Structure is documented below.
  final pulumi.Input<AuthorizedViewSubsetView?>? subsetView,

  /// The name of the Bigtable table in which the authorized view belongs.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'instanceName': instanceName,
      'name': ?name,
      'project': ?project,
      'subsetView':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizedViewSubsetView,
            Map<String, dynamic>
          >(subsetView, (value) => value.toMap()),
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      subsetView: pulumi.decodeOptionalObjectInput(
        map['subsetView'],
        AuthorizedViewSubsetView.fromMap,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
