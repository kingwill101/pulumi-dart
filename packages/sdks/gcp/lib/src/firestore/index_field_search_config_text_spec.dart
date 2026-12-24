// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_field_search_config_text_spec_index_spec.dart';

class const IndexFieldSearchConfigTextSpec({
  /// Specifications for how the field should be indexed. Repeated so that the field can be indexed in multiple ways.
  /// Structure is documented below.
  required final pulumi.Input<List<IndexFieldSearchConfigTextSpecIndexSpec>>
  indexSpecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexSpecs':
          pulumi.Input.mapInputValue<
            List<IndexFieldSearchConfigTextSpecIndexSpec>,
            List<Map<String, dynamic>>
          >(
            indexSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  IndexFieldSearchConfigTextSpecIndexSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexSpecs: pulumi.decodeInput(
        map['indexSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          IndexFieldSearchConfigTextSpecIndexSpec.fromMap,
        ),
      ),
    );
  }
}
