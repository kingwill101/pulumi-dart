// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_fusion_source.dart';

/// {@template pulumi_sentinel_alert_rule_fusion_alert_rule_fusion_args_doc}
/// The set of arguments for AlertRuleFusion.
/// {@endtemplate}
/// {@macro pulumi_sentinel_alert_rule_fusion_alert_rule_fusion_args_doc}
class const AlertRuleFusionArgs({
  /// The GUID of the alert rule template which is used for this Sentinel Fusion Alert Rule. Changing this forces a new Sentinel Fusion Alert Rule to be created.
  required final pulumi.Input<String> alertRuleTemplateGuid,

  /// Should this Sentinel Fusion Alert Rule be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The ID of the Log Analytics Workspace this Sentinel Fusion Alert Rule belongs to. Changing this forces a new Sentinel Fusion Alert Rule to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,
  final pulumi.Input<String?>? name,

  /// One or more `source` blocks as defined below.
  final pulumi.Input<List<AlertRuleFusionSource>?>? sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleTemplateGuid': alertRuleTemplateGuid,
      'enabled': ?enabled,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleFusionSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleFusionSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleTemplateGuid: pulumi.decodeInput(
        map['alertRuleTemplateGuid'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, AlertRuleFusionSource.fromMap),
      ),
    );
  }
}
