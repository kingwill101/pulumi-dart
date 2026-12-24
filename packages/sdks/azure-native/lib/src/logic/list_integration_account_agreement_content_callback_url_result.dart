// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_trigger_list_callback_url_queries_response.dart';

/// Result data returned by listIntegrationAccountAgreementContentCallbackUrl.
class const ListIntegrationAccountAgreementContentCallbackUrlResult({
  /// Gets the workflow trigger callback URL base path.
  final String? basePath,

  /// Gets the workflow trigger callback URL HTTP method.
  final String? method,

  /// Gets the workflow trigger callback URL query parameters.
  final WorkflowTriggerListCallbackUrlQueriesResponse? queries,

  /// Gets the workflow trigger callback URL relative path.
  final String? relativePath,

  /// Gets the workflow trigger callback URL relative path parameters.
  final List<String>? relativePathParameters,

  /// Gets the workflow trigger callback URL.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePath': ?basePath,
      'method': ?method,
      'queries': ?queries?.toMap(),
      'relativePath': ?relativePath,
      'relativePathParameters': ?relativePathParameters,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePath: pulumi.decodeOptional(map['basePath'], pulumi.decodeString),
      method: pulumi.decodeOptional(map['method'], pulumi.decodeString),
      queries: pulumi.decodeNullableObject(
        map['queries'],
        WorkflowTriggerListCallbackUrlQueriesResponse.fromMap,
      ),
      relativePath: pulumi.decodeOptional(
        map['relativePath'],
        pulumi.decodeString,
      ),
      relativePathParameters: pulumi.decodeOptional(
        map['relativePathParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
