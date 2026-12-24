// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Labour settings.
class const LaborSettingsResponse({
  /// Hourly administrator cost.
  required final pulumi.Input<double> hourlyAdminCost,

  /// Physical servers per administrator.
  required final pulumi.Input<int> physicalServersPerAdmin,

  /// Virtual machines per administrator.
  required final pulumi.Input<int> virtualMachinesPerAdmin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hourlyAdminCost': hourlyAdminCost,
      'physicalServersPerAdmin': physicalServersPerAdmin,
      'virtualMachinesPerAdmin': virtualMachinesPerAdmin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hourlyAdminCost: pulumi.decodeInput(
        map['hourlyAdminCost'],
        pulumi.decodeNumber,
      ),
      physicalServersPerAdmin: pulumi.decodeInput(
        map['physicalServersPerAdmin'],
        pulumi.decodeInt,
      ),
      virtualMachinesPerAdmin: pulumi.decodeInput(
        map['virtualMachinesPerAdmin'],
        pulumi.decodeInt,
      ),
    );
  }
}
