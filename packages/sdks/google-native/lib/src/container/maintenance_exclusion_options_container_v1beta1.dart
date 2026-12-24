// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_exclusion_options_scope_container_v1beta1.dart';

/// Represents the Maintenance exclusion option.
class const MaintenanceExclusionOptionsContainerV1beta1({
  /// Scope specifies the upgrade scope which upgrades are blocked by the exclusion.
  final pulumi.Input<MaintenanceExclusionOptionsScopeContainerV1beta1?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceExclusionOptionsScopeContainerV1beta1,
            String
          >(scope, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeEnumOptionalInput(
        map['scope'],
        MaintenanceExclusionOptionsScopeContainerV1beta1.fromValue,
      ),
    );
  }
}
