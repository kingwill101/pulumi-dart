// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_log_data_protection_policy_document_configuration.dart';
import 'get_log_data_protection_policy_document_statement.dart';

/// Result data returned by getLogDataProtectionPolicyDocument.
class const GetLogDataProtectionPolicyDocumentResult({
  final GetLogDataProtectionPolicyDocumentConfiguration? configuration,
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Standard JSON policy document rendered based on the arguments above.
  final String? json,
  final String? name,
  final List<GetLogDataProtectionPolicyDocumentStatement>? statements,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': ?configuration?.toMap(),
      'description': ?description,
      'id': ?id,
      'json': ?json,
      'name': ?name,
      'statements': ?switch (statements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLogDataProtectionPolicyDocumentStatement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        GetLogDataProtectionPolicyDocumentConfiguration.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      json: pulumi.decodeOptional(map['json'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      statements: pulumi.decodeOptional(
        map['statements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLogDataProtectionPolicyDocumentStatement.fromMap,
        ),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
