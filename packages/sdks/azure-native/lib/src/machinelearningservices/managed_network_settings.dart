import 'package:pulumi/pulumi.dart' as pulumi;

import 'fqdn_outbound_rule.dart';
import 'managed_network_provision_status.dart';
import 'private_endpoint_outbound_rule.dart';
import 'service_tag_outbound_rule.dart';

/// Managed Network settings for a machine learning workspace.
class ManagedNetworkSettings {
  /// A flag to indicate if monitoring needs to be enabled for the managed network.
  final pulumi.Input<bool?>? enableNetworkMonitor;

  /// Firewall Sku used for FQDN Rules
  final pulumi.Input<dynamic>? firewallSku;

  /// Isolation mode for the managed network of a machine learning workspace.
  final pulumi.Input<dynamic>? isolationMode;

  /// The Kind of the managed network. Users can switch from V1 to V2 for granular access controls, but cannot switch back to V1 once V2 is enabled.
  final pulumi.Input<dynamic>? managedNetworkKind;

  /// Dictionary of &lt;OutboundRule&gt;
  final pulumi.Input<Map<String, dynamic>?>? outboundRules;

  /// Status of the Provisioning for the managed network of a machine learning workspace.
  final pulumi.Input<ManagedNetworkProvisionStatus?>? status;

  /// Creates a new [ManagedNetworkSettings].
  /// [enableNetworkMonitor] A flag to indicate if monitoring needs to be enabled for the managed network.
  /// [firewallSku] Firewall Sku used for FQDN Rules
  /// [isolationMode] Isolation mode for the managed network of a machine learning workspace.
  /// [managedNetworkKind] The Kind of the managed network. Users can switch from V1 to V2 for granular access controls, but cannot switch back to V1 once V2 is enabled.
  /// [outboundRules] Dictionary of &lt;OutboundRule&gt;
  /// [status] Status of the Provisioning for the managed network of a machine learning workspace.
  new({
    pulumi.Input<bool?>? enableNetworkMonitor,
    this.firewallSku,
    this.isolationMode,
    this.managedNetworkKind,
    this.outboundRules,
    this.status,
  }) : enableNetworkMonitor =
           enableNetworkMonitor ?? pulumi.Input.fromValue(false);

  /// Typed view of [outboundRules].
  pulumi.Output<Map<String, ManagedNetworkSettingsOutboundRulesUnion>?>?
  get outboundRulesValue => outboundRules
      ?.toOutput()
      .apply<Map<String, ManagedNetworkSettingsOutboundRulesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              Map<String, ManagedNetworkSettingsOutboundRulesUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeMap<ManagedNetworkSettingsOutboundRulesUnion>(
                    items,
                    ManagedNetworkSettingsOutboundRulesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableNetworkMonitor': ?enableNetworkMonitor,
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
      enableNetworkMonitor: pulumi.decodeOptionalInput(
        map['enableNetworkMonitor'],
        pulumi.decodeBool,
      ),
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

/// Typed variants selected by the 'type' wire property.
sealed class ManagedNetworkSettingsOutboundRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ManagedNetworkSettingsOutboundRulesUnion item => item,
    FqdnOutboundRule item =>
      ManagedNetworkSettingsOutboundRulesUnionAsFqdnOutboundRule(item),
    PrivateEndpointOutboundRule item =>
      ManagedNetworkSettingsOutboundRulesUnionAsPrivateEndpointOutboundRule(
        item,
      ),
    ServiceTagOutboundRule item =>
      ManagedNetworkSettingsOutboundRulesUnionAsServiceTagOutboundRule(item),
    Map map => pulumi.decodeObject(
      map,
      ManagedNetworkSettingsOutboundRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ManagedNetworkSettingsOutboundRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FQDN' => ManagedNetworkSettingsOutboundRulesUnionAsFqdnOutboundRule(
      FqdnOutboundRule.fromMap(map),
    ),
    'PrivateEndpoint' =>
      ManagedNetworkSettingsOutboundRulesUnionAsPrivateEndpointOutboundRule(
        PrivateEndpointOutboundRule.fromMap(map),
      ),
    'ServiceTag' =>
      ManagedNetworkSettingsOutboundRulesUnionAsServiceTagOutboundRule(
        ServiceTagOutboundRule.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ManagedNetworkSettingsOutboundRulesUnion discriminator',
    ),
  };
}

final class const ManagedNetworkSettingsOutboundRulesUnionAsFqdnOutboundRule(
  final FqdnOutboundRule value,
) extends ManagedNetworkSettingsOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FQDN', ...value.toMap()};
}

final class const ManagedNetworkSettingsOutboundRulesUnionAsPrivateEndpointOutboundRule(
  final PrivateEndpointOutboundRule value,
) extends ManagedNetworkSettingsOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrivateEndpoint', ...value.toMap()};
}

final class const ManagedNetworkSettingsOutboundRulesUnionAsServiceTagOutboundRule(
  final ServiceTagOutboundRule value,
) extends ManagedNetworkSettingsOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceTag', ...value.toMap()};
}
