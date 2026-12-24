// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_config_ingestion_rule_integration_selector.dart';
import 'get_config_ingestion_rule_lineage_enablement.dart';

class const GetConfigIngestionRule({
  /// Selects which integration this rule applies to.
  required final pulumi.Input<List<GetConfigIngestionRuleIntegrationSelector>>
  integrationSelectors,

  /// Configures lineage ingestion enablement for this scope.
  required final pulumi.Input<List<GetConfigIngestionRuleLineageEnablement>>
  lineageEnablements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationSelectors':
          pulumi.Input.mapInputValue<
            List<GetConfigIngestionRuleIntegrationSelector>,
            List<Map<String, dynamic>>
          >(
            integrationSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  GetConfigIngestionRuleIntegrationSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lineageEnablements':
          pulumi.Input.mapInputValue<
            List<GetConfigIngestionRuleLineageEnablement>,
            List<Map<String, dynamic>>
          >(
            lineageEnablements,
            (value) =>
                pulumi.Input.encodeList<
                  GetConfigIngestionRuleLineageEnablement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationSelectors: pulumi.decodeInput(
        map['integrationSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigIngestionRuleIntegrationSelector.fromMap,
        ),
      ),
      lineageEnablements: pulumi.decodeInput(
        map['lineageEnablements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigIngestionRuleLineageEnablement.fromMap,
        ),
      ),
    );
  }
}
