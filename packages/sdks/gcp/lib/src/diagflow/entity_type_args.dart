// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_type_entity.dart';

/// {@template pulumi_diagflow_entity_type_entity_type_args_doc}
/// The set of arguments for EntityType.
/// {@endtemplate}
/// {@macro pulumi_diagflow_entity_type_entity_type_args_doc}
class const EntityTypeArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The name of this entity type to be displayed on the console.
  required final pulumi.Input<String> displayName,

  /// Enables fuzzy entity extraction during classification.
  final pulumi.Input<bool?>? enableFuzzyExtraction,

  /// The collection of entity entries associated with the entity type.
  /// Structure is documented below.
  final pulumi.Input<List<EntityTypeEntity>?>? entities,

  /// Indicates the kind of entity type.
  /// * KIND_MAP: Map entity types allow mapping of a group of synonyms to a reference value.
  /// * KIND_LIST: List entity types contain a set of entries that do not map to reference values. However, list entity
  /// types can contain references to other entity types (with or without aliases).
  /// * KIND_REGEXP: Regexp entity types allow to specify regular expressions in entries values.
  /// Possible values are: `KIND_MAP`, `KIND_LIST`, `KIND_REGEXP`.
  required final pulumi.Input<String> kind,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'enableFuzzyExtraction': ?enableFuzzyExtraction,
      'entities':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntityTypeEntity>,
            List<Map<String, dynamic>>
          >(
            entities,
            (value) =>
                pulumi.Input.encodeList<EntityTypeEntity, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'kind': kind,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enableFuzzyExtraction: pulumi.decodeOptionalInput(
        map['enableFuzzyExtraction'],
        pulumi.decodeBool,
      ),
      entities: pulumi.decodeOptionalInput(
        map['entities'],
        (value) => pulumi.decodeObjectList(value, EntityTypeEntity.fromMap),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
