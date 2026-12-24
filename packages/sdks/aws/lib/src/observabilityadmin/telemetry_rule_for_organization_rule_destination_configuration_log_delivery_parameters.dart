// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryRuleForOrganizationRuleDestinationConfigurationLogDeliveryParameters({
  /// List of log types that the source is sending.
  final pulumi.Input<List<String>?>? logTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logTypes': ?logTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logTypes: pulumi.decodeOptionalInput(
        map['logTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
