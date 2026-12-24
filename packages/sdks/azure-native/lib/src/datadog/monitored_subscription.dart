// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_tag_rules_properties.dart';

/// The list of subscriptions and it's monitoring status by current Datadog monitor.
class const MonitoredSubscription({
  /// The reason of not monitoring the subscription.
  final pulumi.Input<String?>? error,

  /// The state of monitoring.
  final pulumi.Input<dynamic>? status,

  /// The subscriptionId to be monitored.
  final pulumi.Input<String?>? subscriptionId,

  /// Definition of the properties for a TagRules resource.
  final pulumi.Input<MonitoringTagRulesProperties?>? tagRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': ?error,
      'status': ?status,
      'subscriptionId': ?subscriptionId,
      'tagRules':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringTagRulesProperties,
            Map<String, dynamic>
          >(tagRules, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tagRules: pulumi.decodeOptionalObjectInput(
        map['tagRules'],
        MonitoringTagRulesProperties.fromMap,
      ),
    );
  }
}
