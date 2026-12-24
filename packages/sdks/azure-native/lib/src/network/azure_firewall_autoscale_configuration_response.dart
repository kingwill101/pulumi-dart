// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Firewall Autoscale Configuration parameters.
class const AzureFirewallAutoscaleConfigurationResponse({
  /// The maximum number of capacity units for this azure firewall. Use null to reset the value to the service default.
  final pulumi.Input<int?>? maxCapacity,

  /// The minimum number of capacity units for this azure firewall. Use null to reset the value to the service default.
  final pulumi.Input<int?>? minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': ?maxCapacity,
      'minCapacity': ?minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeInt,
      ),
      minCapacity: pulumi.decodeOptionalInput(
        map['minCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
