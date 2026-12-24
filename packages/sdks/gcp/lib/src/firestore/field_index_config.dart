// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_index_config_index.dart';

class const FieldIndexConfig({
  /// The indexes to configure on the field. Order or array contains must be specified.
  /// Structure is documented below.
  final pulumi.Input<List<FieldIndexConfigIndex>?>? indexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<FieldIndexConfigIndex>,
            List<Map<String, dynamic>>
          >(
            indexes,
            (value) =>
                pulumi.Input.encodeList<
                  FieldIndexConfigIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexes: pulumi.decodeOptionalInput(
        map['indexes'],
        (value) =>
            pulumi.decodeObjectList(value, FieldIndexConfigIndex.fromMap),
      ),
    );
  }
}
