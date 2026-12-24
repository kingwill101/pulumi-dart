// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dimension.dart';

/// Definition of PublishMetricAction
class const PublishMetricAction({
  /// Property dimensions
  final pulumi.Input<List<Dimension>?>? dimensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Dimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) => pulumi.Input.encodeList<Dimension, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(value, Dimension.fromMap),
      ),
    );
  }
}
