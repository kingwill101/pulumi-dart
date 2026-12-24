// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_for_organization_rule.dart';
import 'telemetry_rule_for_organization_timeouts.dart';

/// {@template pulumi_observabilityadmin_telemetry_rule_for_organization_telemetry_rule_for_organization_args_doc}
/// The set of arguments for TelemetryRuleForOrganization.
/// {@endtemplate}
/// {@macro pulumi_observabilityadmin_telemetry_rule_for_organization_telemetry_rule_for_organization_args_doc}
class const TelemetryRuleForOrganizationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the organization telemetry rule. See `rule` below.
  required final pulumi.Input<TelemetryRuleForOrganizationRule> rule,

  /// Name of the organization telemetry rule. Must be between 1 and 100 characters and contain only alphanumeric characters, hyphens, underscores, periods, hash symbols, and forward slashes. Changing this argument forces a new resource to be created.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> ruleName,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<TelemetryRuleForOrganizationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'rule':
          pulumi.Input.mapInputValue<
            TelemetryRuleForOrganizationRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'ruleName': ruleName,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleForOrganizationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeObjectInput(
        map['rule'],
        TelemetryRuleForOrganizationRule.fromMap,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TelemetryRuleForOrganizationTimeouts.fromMap,
      ),
    );
  }
}
