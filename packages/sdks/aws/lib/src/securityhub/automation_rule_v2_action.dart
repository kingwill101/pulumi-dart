// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_v2_action_external_integration_configuration.dart';
import 'automation_rule_v2_action_finding_fields_update.dart';

class const AutomationRuleV2Action({
  /// Settings for external integration actions. See `externalIntegrationConfiguration` below.
  final pulumi.Input<AutomationRuleV2ActionExternalIntegrationConfiguration?>?
  externalIntegrationConfiguration,

  /// Settings for updating finding fields. See `findingFieldsUpdate` below.
  final pulumi.Input<AutomationRuleV2ActionFindingFieldsUpdate?>?
  findingFieldsUpdate,

  /// The action type. Valid values: `FINDING_FIELDS_UPDATE`, `EXTERNAL_INTEGRATION`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIntegrationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleV2ActionExternalIntegrationConfiguration,
            Map<String, dynamic>
          >(externalIntegrationConfiguration, (value) => value.toMap()),
      'findingFieldsUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleV2ActionFindingFieldsUpdate,
            Map<String, dynamic>
          >(findingFieldsUpdate, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIntegrationConfiguration: pulumi.decodeOptionalObjectInput(
        map['externalIntegrationConfiguration'],
        AutomationRuleV2ActionExternalIntegrationConfiguration.fromMap,
      ),
      findingFieldsUpdate: pulumi.decodeOptionalObjectInput(
        map['findingFieldsUpdate'],
        AutomationRuleV2ActionFindingFieldsUpdate.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
