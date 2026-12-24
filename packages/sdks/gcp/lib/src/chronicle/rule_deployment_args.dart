// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_deployment_schedule_customizations.dart';

/// {@template pulumi_chronicle_rule_deployment_rule_deployment_args_doc}
/// The set of arguments for RuleDeployment.
/// {@endtemplate}
/// {@macro pulumi_chronicle_rule_deployment_rule_deployment_args_doc}
class const RuleDeploymentArgs({
  /// Whether detections resulting from this deployment should be considered
  /// alerts.
  final pulumi.Input<bool?>? alerting,

  /// The archive state of the rule deployment.
  /// Cannot be set to true unless enabled is set to false i.e.
  /// archiving requires a two-step process: first, disable the rule by
  /// setting 'enabled' to false, then set 'archive' to true.
  /// If set to true, alerting will automatically be set to false.
  /// If currently set to true, enabled, alerting, and runFrequency cannot be
  /// updated.
  final pulumi.Input<bool?>? archived,

  /// Whether the rule is currently deployed continuously against incoming data.
  final pulumi.Input<bool?>? enabled,

  /// The unique identifier for the Chronicle instance, which is the same as the customer ID.
  required final pulumi.Input<String> instance,

  /// The location of the resource. This is the geographical region where the Chronicle instance resides, such as "us" or "europe-west2".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Rule ID of the rule.
  required final pulumi.Input<String> rule,

  /// The run frequency of the rule deployment.
  /// Possible values:
  /// LIVE
  /// HOURLY
  /// DAILY
  /// LIVE_CUSTOMIZABLE
  /// HOURLY_CUSTOMIZABLE
  /// Note: Certain legacy run frequencies are deprecated. For multi-event rules, use LIVE_CUSTOMIZABLE or HOURLY_CUSTOMIZABLE (for match windows &lt;=2d), or DAILY (for match windows &gt;2d).
  /// Legacy values LIVE and HOURLY are mapped to their customizable counterparts on the backend. DAILY for &lt;=2d match window multi-event rules will be happed to HOURLY_CUSTOMIZABLE.
  /// For single-event rules, HOURLY and DAILY are deprecated and mapped to LIVE. If you continue to use deprecated values in your Terraform configuration, Terraform will silently
  /// suppress the diff and ignore the changes to prevent infinite update loops.
  final pulumi.Input<String?>? runFrequency,

  /// The schedule customizations of the rule deployment. Only valid for
  /// customizable run frequencies.
  /// Structure is documented below.
  final pulumi.Input<RuleDeploymentScheduleCustomizations?>?
  scheduleCustomizations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerting': ?alerting,
      'archived': ?archived,
      'enabled': ?enabled,
      'instance': instance,
      'location': location,
      'project': ?project,
      'rule': rule,
      'runFrequency': ?runFrequency,
      'scheduleCustomizations':
          ?pulumi.Input.mapOptionalInputValue<
            RuleDeploymentScheduleCustomizations,
            Map<String, dynamic>
          >(scheduleCustomizations, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerting: pulumi.decodeOptionalInput(map['alerting'], pulumi.decodeBool),
      archived: pulumi.decodeOptionalInput(map['archived'], pulumi.decodeBool),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rule: pulumi.decodeInput(map['rule'], pulumi.decodeString),
      runFrequency: pulumi.decodeOptionalInput(
        map['runFrequency'],
        pulumi.decodeString,
      ),
      scheduleCustomizations: pulumi.decodeOptionalObjectInput(
        map['scheduleCustomizations'],
        RuleDeploymentScheduleCustomizations.fromMap,
      ),
    );
  }
}
