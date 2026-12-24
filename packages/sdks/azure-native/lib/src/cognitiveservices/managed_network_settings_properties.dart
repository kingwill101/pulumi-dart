// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_network_settings_ex.dart';

/// The properties of the managed network settings of a cognitive services account.
class const ManagedNetworkSettingsProperties({
  /// Managed Network settings for a cognitive services account.
  final pulumi.Input<ManagedNetworkSettingsEx?>? managedNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNetworkSettingsEx,
            Map<String, dynamic>
          >(managedNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedNetwork: pulumi.decodeOptionalObjectInput(
        map['managedNetwork'],
        ManagedNetworkSettingsEx.fromMap,
      ),
    );
  }
}
