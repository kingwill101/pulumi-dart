// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterConditionLabelNameCondition({
  /// Label name to match (alphanumeric, underscores, hyphens, and colons; up to 1024 characters).
  final pulumi.Input<String?>? labelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelName': ?labelName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelName: pulumi.decodeOptionalInput(
        map['labelName'],
        pulumi.decodeString,
      ),
    );
  }
}
