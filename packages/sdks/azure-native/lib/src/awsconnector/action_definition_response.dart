// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'publish_metric_action_response.dart';

/// Definition of ActionDefinition
class const ActionDefinitionResponse({
  /// Property publishMetricAction
  final pulumi.Input<PublishMetricActionResponse?>? publishMetricAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishMetricAction':
          ?pulumi.Input.mapOptionalInputValue<
            PublishMetricActionResponse,
            Map<String, dynamic>
          >(publishMetricAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishMetricAction: pulumi.decodeOptionalObjectInput(
        map['publishMetricAction'],
        PublishMetricActionResponse.fromMap,
      ),
    );
  }
}
