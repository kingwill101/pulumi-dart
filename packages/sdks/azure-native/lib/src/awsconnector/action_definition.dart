// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'publish_metric_action.dart';

/// Definition of ActionDefinition
class const ActionDefinition({
  /// Property publishMetricAction
  final pulumi.Input<PublishMetricAction?>? publishMetricAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishMetricAction':
          ?pulumi.Input.mapOptionalInputValue<
            PublishMetricAction,
            Map<String, dynamic>
          >(publishMetricAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishMetricAction: pulumi.decodeOptionalObjectInput(
        map['publishMetricAction'],
        PublishMetricAction.fromMap,
      ),
    );
  }
}
