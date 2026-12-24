// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_index_config.dart';
import 'field_ttl_config.dart';

/// {@template pulumi_firestore_field_field_args_doc}
/// The set of arguments for Field.
/// {@endtemplate}
/// {@macro pulumi_firestore_field_field_args_doc}
class const FieldArgs({
  /// The id of the collection group to configure.
  required final pulumi.Input<String> collection,

  /// The Firestore database id. Defaults to `"(default)"`.
  final pulumi.Input<String?>? database,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The id of the field to configure.
  required final pulumi.Input<String> field,

  /// The single field index configuration for this field.
  /// Creating an index configuration for this field will override any inherited configuration with the
  /// indexes specified. Configuring the index configuration with an empty block disables all indexes on
  /// the field.
  /// Structure is documented below.
  final pulumi.Input<FieldIndexConfig?>? indexConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Whether to skip waiting for the field operation to complete.
  final pulumi.Input<bool?>? skipWait,

  /// The TTL configuration for this Field. If set to an empty (i.e. `ttlConfig {}`) or non-empty block, a TTL policy is configured based on the field. If unset, a TTL policy is not configured (or will be disabled upon updating the resource).
  /// Structure is documented below.
  final pulumi.Input<FieldTtlConfig?>? ttlConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': collection,
      'database': ?database,
      'deletionPolicy': ?deletionPolicy,
      'field': field,
      'indexConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FieldIndexConfig,
            Map<String, dynamic>
          >(indexConfig, (value) => value.toMap()),
      'project': ?project,
      'skipWait': ?skipWait,
      'ttlConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FieldTtlConfig,
            Map<String, dynamic>
          >(ttlConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeInput(map['collection'], pulumi.decodeString),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      indexConfig: pulumi.decodeOptionalObjectInput(
        map['indexConfig'],
        FieldIndexConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      skipWait: pulumi.decodeOptionalInput(map['skipWait'], pulumi.decodeBool),
      ttlConfig: pulumi.decodeOptionalObjectInput(
        map['ttlConfig'],
        FieldTtlConfig.fromMap,
      ),
    );
  }
}
