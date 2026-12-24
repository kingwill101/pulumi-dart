// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elastic_get_monitored_subscription_args_doc}
/// Arguments for getMonitoredSubscription.
/// {@endtemplate}
/// {@macro pulumi_elastic_get_monitored_subscription_args_doc}
class const GetMonitoredSubscriptionArgs({
  /// The configuration name. Only 'default' value is supported.
  required final pulumi.Input<String> configurationName,

  /// Monitor resource name
  required final pulumi.Input<String> monitorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'monitorName': monitorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
