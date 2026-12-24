// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_log_data_protection_policy_document_configuration.dart';
import 'get_log_data_protection_policy_document_statement.dart';

/// {@template pulumi_cloudwatch_get_log_data_protection_policy_document_get_log_data_protection_policy_document_args_doc}
/// Arguments for getLogDataProtectionPolicyDocument.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_get_log_data_protection_policy_document_get_log_data_protection_policy_document_args_doc}
class const GetLogDataProtectionPolicyDocumentArgs({
  final pulumi.Input<GetLogDataProtectionPolicyDocumentConfiguration?>?
  configuration,
  final pulumi.Input<String?>? description,

  /// The name of the data protection policy document.
  required final pulumi.Input<String> name,

  /// Configures the data protection policy.
  ///
  /// &gt; There must be exactly two statements: the first with an `audit` operation, and the second with a `deidentify` operation.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<GetLogDataProtectionPolicyDocumentStatement>>
  statements,
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            GetLogDataProtectionPolicyDocumentConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'description': ?description,
      'name': name,
      'statements':
          pulumi.Input.mapInputValue<
            List<GetLogDataProtectionPolicyDocumentStatement>,
            List<Map<String, dynamic>>
          >(
            statements,
            (value) =>
                pulumi.Input.encodeList<
                  GetLogDataProtectionPolicyDocumentStatement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        GetLogDataProtectionPolicyDocumentConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      statements: pulumi.decodeInput(
        map['statements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLogDataProtectionPolicyDocumentStatement.fromMap,
        ),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
