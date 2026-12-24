// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyperv_virtualization_management_settings.dart';
import 'other_management_costs_settings.dart';
import 'third_party_management_settings.dart';

/// Management settings.
class const ManagementSettings({
  /// HyperV Virtualization Management Settings.
  required final pulumi.Input<HypervVirtualizationManagementSettings>
  hypervVirtualizationManagementSettings,

  /// Other Management Costs Settings.
  required final pulumi.Input<OtherManagementCostsSettings>
  otherManagementCostsSettings,

  /// Third Party Management Settings.
  required final pulumi.Input<ThirdPartyManagementSettings>
  thirdPartyManagementSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hypervVirtualizationManagementSettings':
          pulumi.Input.mapInputValue<
            HypervVirtualizationManagementSettings,
            Map<String, dynamic>
          >(hypervVirtualizationManagementSettings, (value) => value.toMap()),
      'otherManagementCostsSettings':
          pulumi.Input.mapInputValue<
            OtherManagementCostsSettings,
            Map<String, dynamic>
          >(otherManagementCostsSettings, (value) => value.toMap()),
      'thirdPartyManagementSettings':
          pulumi.Input.mapInputValue<
            ThirdPartyManagementSettings,
            Map<String, dynamic>
          >(thirdPartyManagementSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hypervVirtualizationManagementSettings: pulumi.decodeObjectInput(
        map['hypervVirtualizationManagementSettings'],
        HypervVirtualizationManagementSettings.fromMap,
      ),
      otherManagementCostsSettings: pulumi.decodeObjectInput(
        map['otherManagementCostsSettings'],
        OtherManagementCostsSettings.fromMap,
      ),
      thirdPartyManagementSettings: pulumi.decodeObjectInput(
        map['thirdPartyManagementSettings'],
        ThirdPartyManagementSettings.fromMap,
      ),
    );
  }
}
