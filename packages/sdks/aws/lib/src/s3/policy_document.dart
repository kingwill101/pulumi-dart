// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../iam/policy_document_version.dart';
import '../iam/policy_statement.dart';

/// Represents an AWS IAM policy document that defines permissions for AWS resources and actions.
class const PolicyDocument({
  final pulumi.Input<String?>? id,
  required final pulumi.Input<List<PolicyStatement>> statement,
  required final pulumi.Input<PolicyDocumentVersion> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'Id': ?id,
      'Statement':
          pulumi.Input.mapInputValue<
            List<PolicyStatement>,
            List<Map<String, dynamic>>
          >(
            statement,
            (value) =>
                pulumi.Input.encodeList<PolicyStatement, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'Version': pulumi.Input.mapInputValue<PolicyDocumentVersion, String>(
        version,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['Id'], pulumi.decodeString),
      statement: pulumi.decodeInput(
        map['Statement'],
        (value) => pulumi.decodeObjectList(value, PolicyStatement.fromMap),
      ),
      version: pulumi.decodeEnumInput(
        map['Version'],
        PolicyDocumentVersion.fromValue,
      ),
    );
  }
}
