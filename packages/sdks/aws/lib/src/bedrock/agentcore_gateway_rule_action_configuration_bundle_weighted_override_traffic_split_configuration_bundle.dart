// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayRuleActionConfigurationBundleWeightedOverrideTrafficSplitConfigurationBundle({
  /// ARN of the configuration bundle to apply.
  required final pulumi.Input<String> bundleArn,

  /// Version (UUID) of the configuration bundle to apply.
  required final pulumi.Input<String> bundleVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleArn': bundleArn,
      'bundleVersion': bundleVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleArn: pulumi.decodeInput(map['bundleArn'], pulumi.decodeString),
      bundleVersion: pulumi.decodeInput(
        map['bundleVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
