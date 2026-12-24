// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferenceSchemaField({
  /// Optional. Field category.
  final pulumi.Input<String?>? category,

  /// Optional. A brief description of the field.
  final pulumi.Input<String?>? description,

  /// Optional. The mode of the field (e.g., NULLABLE, REPEATED).
  final pulumi.Input<String?>? mode,

  /// Optional. The name of the field.
  final pulumi.Input<String?>? name,

  /// Optional. Recursive property for nested schema structures, encoded as a JSON string representing a list of Field objects.
  final pulumi.Input<String?>? subfields,

  /// Optional. A list of alternative names or synonyms that can be used to refer to this field.
  final pulumi.Input<List<String>?>? synonyms,

  /// Optional. A list of tags or keywords associated with the field, used for categorization.
  final pulumi.Input<List<String>?>? tags,

  /// Optional. The type of the field.
  final pulumi.Input<String?>? type,

  /// Optional. Value format of the field.
  final pulumi.Input<String?>? valueFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'description': ?description,
      'mode': ?mode,
      'name': ?name,
      'subfields': ?subfields,
      'synonyms': ?synonyms,
      'tags': ?tags,
      'type': ?type,
      'valueFormat': ?valueFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subfields: pulumi.decodeOptionalInput(
        map['subfields'],
        pulumi.decodeString,
      ),
      synonyms: pulumi.decodeOptionalInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      valueFormat: pulumi.decodeOptionalInput(
        map['valueFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
