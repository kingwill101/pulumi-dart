// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_field_search_config_geo_spec.dart';
import 'index_field_search_config_text_spec.dart';

class const IndexFieldSearchConfig({
  /// The specification for building a geo search index for a field.
  /// Structure is documented below.
  final pulumi.Input<IndexFieldSearchConfigGeoSpec?>? geoSpec,

  /// The specification for building a text search index for a field.
  /// Structure is documented below.
  final pulumi.Input<IndexFieldSearchConfigTextSpec?>? textSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoSpec':
          ?pulumi.Input.mapOptionalInputValue<
            IndexFieldSearchConfigGeoSpec,
            Map<String, dynamic>
          >(geoSpec, (value) => value.toMap()),
      'textSpec':
          ?pulumi.Input.mapOptionalInputValue<
            IndexFieldSearchConfigTextSpec,
            Map<String, dynamic>
          >(textSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoSpec: pulumi.decodeOptionalObjectInput(
        map['geoSpec'],
        IndexFieldSearchConfigGeoSpec.fromMap,
      ),
      textSpec: pulumi.decodeOptionalObjectInput(
        map['textSpec'],
        IndexFieldSearchConfigTextSpec.fromMap,
      ),
    );
  }
}
