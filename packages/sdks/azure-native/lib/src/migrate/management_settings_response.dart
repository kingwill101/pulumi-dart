// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyperv_virtualization_management_settings_response.dart';
import 'other_management_costs_settings_response.dart';
import 'third_party_management_settings_response.dart';

/// Management settings.
class const ManagementSettingsResponse({
  /// HyperV Virtualization Management Settings.
  required final pulumi.Input<HypervVirtualizationManagementSettingsResponse>
  hypervVirtualizationManagementSettings,

  /// Other Management Costs Settings.
  required final pulumi.Input<OtherManagementCostsSettingsResponse>
  otherManagementCostsSettings,

  /// Third Party Management Settings.
  required final pulumi.Input<ThirdPartyManagementSettingsResponse>
  thirdPartyManagementSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hypervVirtualizationManagementSettings':
          pulumi.Input.mapInputValue<
            HypervVirtualizationManagementSettingsResponse,
            Map<String, dynamic>
          >(hypervVirtualizationManagementSettings, (value) => value.toMap()),
      'otherManagementCostsSettings':
          pulumi.Input.mapInputValue<
            OtherManagementCostsSettingsResponse,
            Map<String, dynamic>
          >(otherManagementCostsSettings, (value) => value.toMap()),
      'thirdPartyManagementSettings':
          pulumi.Input.mapInputValue<
            ThirdPartyManagementSettingsResponse,
            Map<String, dynamic>
          >(thirdPartyManagementSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hypervVirtualizationManagementSettings: pulumi.decodeObjectInput(
        map['hypervVirtualizationManagementSettings'],
        HypervVirtualizationManagementSettingsResponse.fromMap,
      ),
      otherManagementCostsSettings: pulumi.decodeObjectInput(
        map['otherManagementCostsSettings'],
        OtherManagementCostsSettingsResponse.fromMap,
      ),
      thirdPartyManagementSettings: pulumi.decodeObjectInput(
        map['thirdPartyManagementSettings'],
        ThirdPartyManagementSettingsResponse.fromMap,
      ),
    );
  }
}
