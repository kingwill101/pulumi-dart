// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Other Management Costs Settings.
class const OtherManagementCostsSettingsResponse({
  /// Data Protection Cost Per Server Per Year.
  required final pulumi.Input<double> dataProtectionCostPerServerPerYear,

  /// Monitoring Cost Per Server Per Year.
  required final pulumi.Input<double> monitoringCostPerServerPerYear,

  /// Patching Cost Per Server Per Year.
  required final pulumi.Input<double> patchingCostPerServerPerYear,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataProtectionCostPerServerPerYear': dataProtectionCostPerServerPerYear,
      'monitoringCostPerServerPerYear': monitoringCostPerServerPerYear,
      'patchingCostPerServerPerYear': patchingCostPerServerPerYear,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataProtectionCostPerServerPerYear: pulumi.decodeInput(
        map['dataProtectionCostPerServerPerYear'],
        pulumi.decodeNumber,
      ),
      monitoringCostPerServerPerYear: pulumi.decodeInput(
        map['monitoringCostPerServerPerYear'],
        pulumi.decodeNumber,
      ),
      patchingCostPerServerPerYear: pulumi.decodeInput(
        map['patchingCostPerServerPerYear'],
        pulumi.decodeNumber,
      ),
    );
  }
}
