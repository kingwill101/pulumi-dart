// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_source_entity_source_template.dart';

class const DashboardSourceEntity({
  /// Source template. See `sourceTemplate`.
  final pulumi.Input<DashboardSourceEntitySourceTemplate?>? sourceTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardSourceEntitySourceTemplate,
            Map<String, dynamic>
          >(sourceTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceTemplate: pulumi.decodeOptionalObjectInput(
        map['sourceTemplate'],
        DashboardSourceEntitySourceTemplate.fromMap,
      ),
    );
  }
}
