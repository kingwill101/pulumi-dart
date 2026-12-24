// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'centralization_rule_for_organization_rule_destination.dart';
import 'centralization_rule_for_organization_rule_source.dart';

class const CentralizationRuleForOrganizationRule({
  /// Configuration block for the destination where telemetry will be centralized. See `destination` Block below.
  required final pulumi.Input<CentralizationRuleForOrganizationRuleDestination>
  destination,

  /// Configuration block for the source of logs to be centralized. See `source` Block below.
  required final pulumi.Input<CentralizationRuleForOrganizationRuleSource>
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            CentralizationRuleForOrganizationRuleDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'source':
          pulumi.Input.mapInputValue<
            CentralizationRuleForOrganizationRuleSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        CentralizationRuleForOrganizationRuleDestination.fromMap,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        CentralizationRuleForOrganizationRuleSource.fromMap,
      ),
    );
  }
}
