// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_field_search_config.dart';
import 'index_field_vector_config.dart';

class const IndexField({
  /// Indicates that this field supports operations on arrayValues. Only one of `order`, `arrayConfig`, `searchConfig` and
  /// `vectorConfig` can be specified.
  /// Possible values are: `CONTAINS`.
  final pulumi.Input<String?>? arrayConfig,

  /// Name of the field.
  final pulumi.Input<String?>? fieldPath,

  /// Indicates that this field supports ordering by the specified order or comparing using =, &lt;, &lt;=, &gt;, &gt;=.
  /// Only one of `order`, `arrayConfig`, `searchConfig` and `vectorConfig` can be specified.
  /// Possible values are: `ASCENDING`, `DESCENDING`.
  final pulumi.Input<String?>? order,

  /// Indicates that this field supports text or geo-search operations. Only one of `order`, `arrayConfig`, `searchConfig` and
  /// `vectorConfig` can be specified.
  /// Structure is documented below.
  final pulumi.Input<IndexFieldSearchConfig?>? searchConfig,

  /// Indicates that this field supports vector search operations. Only one of `order`, `arrayConfig`, `searchConfig` and
  /// `vectorConfig` can be specified. Vector Fields should come after the field path `__name__`.
  /// Structure is documented below.
  final pulumi.Input<IndexFieldVectorConfig?>? vectorConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayConfig': ?arrayConfig,
      'fieldPath': ?fieldPath,
      'order': ?order,
      'searchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IndexFieldSearchConfig,
            Map<String, dynamic>
          >(searchConfig, (value) => value.toMap()),
      'vectorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IndexFieldVectorConfig,
            Map<String, dynamic>
          >(vectorConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayConfig: pulumi.decodeOptionalInput(
        map['arrayConfig'],
        pulumi.decodeString,
      ),
      fieldPath: pulumi.decodeOptionalInput(
        map['fieldPath'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      searchConfig: pulumi.decodeOptionalObjectInput(
        map['searchConfig'],
        IndexFieldSearchConfig.fromMap,
      ),
      vectorConfig: pulumi.decodeOptionalObjectInput(
        map['vectorConfig'],
        IndexFieldVectorConfig.fromMap,
      ),
    );
  }
}
