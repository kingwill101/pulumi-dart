// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The remediation failure threshold settings
class const RemediationPropertiesFailureThresholdResponse({
  /// A number between 0.0 to 1.0 representing the percentage failure threshold. The remediation will fail if the percentage of failed remediation operations (i.e. failed deployments) exceeds this threshold.
  final pulumi.Input<double?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'percentage': ?percentage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
