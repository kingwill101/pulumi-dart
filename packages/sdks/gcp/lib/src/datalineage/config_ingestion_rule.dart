// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_ingestion_rule_integration_selector.dart';
import 'config_ingestion_rule_lineage_enablement.dart';

class const ConfigIngestionRule({
  /// Selects which integration this rule applies to.
  /// Structure is documented below.
  required final pulumi.Input<ConfigIngestionRuleIntegrationSelector>
  integrationSelector,

  /// Configures lineage ingestion enablement for this scope.
  /// Structure is documented below.
  required final pulumi.Input<ConfigIngestionRuleLineageEnablement>
  lineageEnablement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationSelector':
          pulumi.Input.mapInputValue<
            ConfigIngestionRuleIntegrationSelector,
            Map<String, dynamic>
          >(integrationSelector, (value) => value.toMap()),
      'lineageEnablement':
          pulumi.Input.mapInputValue<
            ConfigIngestionRuleLineageEnablement,
            Map<String, dynamic>
          >(lineageEnablement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationSelector: pulumi.decodeObjectInput(
        map['integrationSelector'],
        ConfigIngestionRuleIntegrationSelector.fromMap,
      ),
      lineageEnablement: pulumi.decodeObjectInput(
        map['lineageEnablement'],
        ConfigIngestionRuleLineageEnablement.fromMap,
      ),
    );
  }
}
