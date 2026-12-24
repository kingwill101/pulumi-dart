// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_template_encryption_configuration.dart';
import 'query_template_routine.dart';

/// Input properties used for looking up and filtering QueryTemplate resources.
class const QueryTemplateState({
  /// Timestamp when the QueryTemplate was created.
  final pulumi.Input<String?>? createTime,

  /// The ID of the data exchange. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  final pulumi.Input<String?>? dataExchangeId,

  /// Sets the policy for deleting the QueryTemplate. Defaults to `DELETE_IF_DRAFTED`.
  /// * `ABANDON`: Untracks the resource from Terraform state but leaves it intact in BigQuery.
  /// * `DELETE`: Deletes the QueryTemplate from BigQuery.
  /// * `DELETE_IF_DRAFTED`: Deletes the QueryTemplate only if it is in a `DRAFTED` state; otherwise, it abandons it.
  /// * `PREVENT`: Prevents deletion of the QueryTemplate.
  final pulumi.Input<String?>? deletionPolicy,

  /// Short description of the QueryTemplate. The description must not contain
  /// Unicode non-characters and C0 and C1 control codes except tabs,
  /// new lines, carriage returns, and page breaks.
  /// Default value is an empty string. Max length: 2000 bytes.
  final pulumi.Input<String?>? description,

  /// Human-readable display name of the QueryTemplate. The display name must
  /// contain only Unicode letters, numbers (0-9), underscores (_), dashes (-),
  /// spaces ( ), ampersands (&) and can't start or end with spaces. Default
  /// value is an empty string.
  final pulumi.Input<String?>? displayName,

  /// Documentation describing the QueryTemplate.
  final pulumi.Input<String?>? documentation,

  /// Encryption configuration for the query template.
  /// If set, the customer-managed KMS key is used to encrypt the query
  /// template definition body.
  /// Structure is documented below.
  final pulumi.Input<QueryTemplateEncryptionConfiguration?>?
  encryptionConfiguration,

  /// The name of the location this data exchange query template.
  final pulumi.Input<String?>? location,

  /// The resource name of the QueryTemplate. e.g. `projects/myproject/locations/us/dataExchanges/123/queryTemplates/456`
  final pulumi.Input<String?>? name,

  /// Email or URL of the primary point of contact of the QueryTemplate.
  final pulumi.Input<String?>? primaryContact,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Unique QueryTemplate ID.
  final pulumi.Input<String?>? queryTemplateId,

  /// The routine associated with the QueryTemplate.
  /// Structure is documented below.
  final pulumi.Input<QueryTemplateRoutine?>? routine,

  /// The QueryTemplate lifecycle state.
  final pulumi.Input<String?>? state,

  /// If set to `true`, the QueryTemplate will be submitted for approval and cannot be updated afterwards. This is a one-time action.
  final pulumi.Input<bool?>? submit,

  /// Timestamp when the QueryTemplate was last modified.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataExchangeId': ?dataExchangeId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'documentation': ?documentation,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            QueryTemplateEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'primaryContact': ?primaryContact,
      'project': ?project,
      'queryTemplateId': ?queryTemplateId,
      'routine':
          ?pulumi.Input.mapOptionalInputValue<
            QueryTemplateRoutine,
            Map<String, dynamic>
          >(routine, (value) => value.toMap()),
      'state': ?state,
      'submit': ?submit,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataExchangeId: pulumi.decodeOptionalInput(
        map['dataExchangeId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentation: pulumi.decodeOptionalInput(
        map['documentation'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        QueryTemplateEncryptionConfiguration.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryContact: pulumi.decodeOptionalInput(
        map['primaryContact'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queryTemplateId: pulumi.decodeOptionalInput(
        map['queryTemplateId'],
        pulumi.decodeString,
      ),
      routine: pulumi.decodeOptionalObjectInput(
        map['routine'],
        QueryTemplateRoutine.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      submit: pulumi.decodeOptionalInput(map['submit'], pulumi.decodeBool),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
