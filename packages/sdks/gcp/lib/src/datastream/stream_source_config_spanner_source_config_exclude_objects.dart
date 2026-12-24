// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_spanner_source_config_exclude_objects_schema.dart';

class const StreamSourceConfigSpannerSourceConfigExcludeObjects({
  /// Spanner schemas in the database
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamSourceConfigSpannerSourceConfigExcludeObjectsSchema>
  >
  schemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemas':
          pulumi.Input.mapInputValue<
            List<StreamSourceConfigSpannerSourceConfigExcludeObjectsSchema>,
            List<Map<String, dynamic>>
          >(
            schemas,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigSpannerSourceConfigExcludeObjectsSchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemas: pulumi.decodeInput(
        map['schemas'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigSpannerSourceConfigExcludeObjectsSchema.fromMap,
        ),
      ),
    );
  }
}
