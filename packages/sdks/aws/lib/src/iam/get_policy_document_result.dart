// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_document_statement.dart';

/// Result data returned by getPolicyDocument.
class const GetPolicyDocumentResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Standard JSON policy document rendered based on the arguments above.
  final String? json,

  /// Minified JSON policy document rendered based on the arguments above.
  final String? minifiedJson,
  final String? overrideJson,
  final List<String>? overridePolicyDocuments,
  final String? policyId,
  final String? sourceJson,
  final List<String>? sourcePolicyDocuments,
  final List<GetPolicyDocumentStatement>? statements,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'json': ?json,
      'minifiedJson': ?minifiedJson,
      'overrideJson': ?overrideJson,
      'overridePolicyDocuments': ?overridePolicyDocuments,
      'policyId': ?policyId,
      'sourceJson': ?sourceJson,
      'sourcePolicyDocuments': ?sourcePolicyDocuments,
      'statements': ?switch (statements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPolicyDocumentStatement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      json: pulumi.decodeOptional(map['json'], pulumi.decodeString),
      minifiedJson: pulumi.decodeOptional(
        map['minifiedJson'],
        pulumi.decodeString,
      ),
      overrideJson: pulumi.decodeOptional(
        map['overrideJson'],
        pulumi.decodeString,
      ),
      overridePolicyDocuments: pulumi.decodeOptional(
        map['overridePolicyDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      sourceJson: pulumi.decodeOptional(map['sourceJson'], pulumi.decodeString),
      sourcePolicyDocuments: pulumi.decodeOptional(
        map['sourcePolicyDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statements: pulumi.decodeOptional(
        map['statements'],
        (value) =>
            pulumi.decodeObjectList(value, GetPolicyDocumentStatement.fromMap),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
