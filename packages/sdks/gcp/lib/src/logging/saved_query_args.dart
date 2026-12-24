// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'saved_query_logging_query.dart';
import 'saved_query_ops_analytics_query.dart';

/// {@template pulumi_logging_saved_query_saved_query_args_doc}
/// The set of arguments for SavedQuery.
/// {@endtemplate}
/// {@macro pulumi_logging_saved_query_saved_query_args_doc}
class const SavedQueryArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the saved query.
  final pulumi.Input<String?>? description,

  /// The user-visible display name of the saved query.
  required final pulumi.Input<String> displayName,

  /// The location of the resource see
  /// [supported regions](https://docs.cloud.google.com/logging/docs/region-support#bucket-regions).
  required final pulumi.Input<String> location,

  /// The contents of the saved query.
  /// Structure is documented below.
  final pulumi.Input<SavedQueryLoggingQuery?>? loggingQuery,

  /// The name of the saved query. For example: `my-saved-query`
  final pulumi.Input<String?>? name,

  /// The contents of the saved query.
  /// Structure is documented below.
  final pulumi.Input<SavedQueryOpsAnalyticsQuery?>? opsAnalyticsQuery,

  /// The parent of the resource.
  required final pulumi.Input<String> parent,

  /// The visibility of the saved query.
  /// Possible values are: `SHARED`, `PRIVATE`.
  required final pulumi.Input<String> visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'location': location,
      'loggingQuery':
          ?pulumi.Input.mapOptionalInputValue<
            SavedQueryLoggingQuery,
            Map<String, dynamic>
          >(loggingQuery, (value) => value.toMap()),
      'name': ?name,
      'opsAnalyticsQuery':
          ?pulumi.Input.mapOptionalInputValue<
            SavedQueryOpsAnalyticsQuery,
            Map<String, dynamic>
          >(opsAnalyticsQuery, (value) => value.toMap()),
      'parent': parent,
      'visibility': visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      loggingQuery: pulumi.decodeOptionalObjectInput(
        map['loggingQuery'],
        SavedQueryLoggingQuery.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      opsAnalyticsQuery: pulumi.decodeOptionalObjectInput(
        map['opsAnalyticsQuery'],
        SavedQueryOpsAnalyticsQuery.fromMap,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      visibility: pulumi.decodeInput(map['visibility'], pulumi.decodeString),
    );
  }
}
