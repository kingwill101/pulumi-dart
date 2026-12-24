// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_network_provision_status.dart';

class const ManagedNetworkSettingsEx({
  /// Firewall Sku used for FQDN Rules
  final pulumi.Input<dynamic>? firewallSku,

  /// Isolation mode for the managed network of a cognitive services account.
  final pulumi.Input<dynamic>? isolationMode,

  /// The Kind of the managed network. Users can switch from V1 to V2 for granular access controls, but cannot switch back to V1 once V2 is enabled.
  final pulumi.Input<dynamic>? managedNetworkKind,

  /// Dictionary of &lt;OutboundRule&gt;
  final pulumi.Input<Map<String, dynamic>?>? outboundRules,

  /// Status of the Provisioning for the managed network of a cognitive services account.
  final pulumi.Input<ManagedNetworkProvisionStatus?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallSku': ?firewallSku,
      'isolationMode': ?isolationMode,
      'managedNetworkKind': ?managedNetworkKind,
      'outboundRules': ?outboundRules,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNetworkProvisionStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallSku: pulumi.decodeOptionalInput(
        map['firewallSku'],
        (value) => value,
      ),
      isolationMode: pulumi.decodeOptionalInput(
        map['isolationMode'],
        (value) => value,
      ),
      managedNetworkKind: pulumi.decodeOptionalInput(
        map['managedNetworkKind'],
        (value) => value,
      ),
      outboundRules: pulumi.decodeOptionalInput(
        map['outboundRules'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ManagedNetworkProvisionStatus.fromMap,
      ),
    );
  }
}
