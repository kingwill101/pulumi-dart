// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_list.dart';

/// {@template pulumi_elastic_monitored_subscription_args_doc}
/// The set of arguments for MonitoredSubscription.
/// {@endtemplate}
/// {@macro pulumi_elastic_monitored_subscription_args_doc}
class const MonitoredSubscriptionArgs({
  /// The configuration name. Only 'default' value is supported.
  final pulumi.Input<String?>? configurationName,

  /// Monitor resource name
  required final pulumi.Input<String> monitorName,

  /// The request to update subscriptions needed to be monitored by the Elastic monitor resource.
  final pulumi.Input<SubscriptionList?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': ?configurationName,
      'monitorName': monitorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionList,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SubscriptionList.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
