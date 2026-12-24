// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_properties.dart';

/// {@template pulumi_workloads_alert_args_doc}
/// The set of arguments for Alert.
/// {@endtemplate}
/// {@macro pulumi_workloads_alert_args_doc}
class const AlertArgs({
  /// Name of the SAP monitor alert resource.
  final pulumi.Input<String?>? alertName,

  /// Describes the properties of an alert.
  final pulumi.Input<AlertRuleProperties?>? alertRuleProperties,

  /// Name of the SAP monitor resource.
  required final pulumi.Input<String> monitorName,

  /// Name of provider instances associated with the alert.
  final pulumi.Input<List<String>?>? providerNames,

  /// The provider type for alert. For example, the value can be SapHana.
  final pulumi.Input<String?>? providerType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the alert template from which it was created.
  final pulumi.Input<String?>? templateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertName': ?alertName,
      'alertRuleProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AlertRuleProperties,
            Map<String, dynamic>
          >(alertRuleProperties, (value) => value.toMap()),
      'monitorName': monitorName,
      'providerNames': ?providerNames,
      'providerType': ?providerType,
      'resourceGroupName': resourceGroupName,
      'templateName': ?templateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertName: pulumi.decodeOptionalInput(
        map['alertName'],
        pulumi.decodeString,
      ),
      alertRuleProperties: pulumi.decodeOptionalObjectInput(
        map['alertRuleProperties'],
        AlertRuleProperties.fromMap,
      ),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      providerNames: pulumi.decodeOptionalInput(
        map['providerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
    );
  }
}
