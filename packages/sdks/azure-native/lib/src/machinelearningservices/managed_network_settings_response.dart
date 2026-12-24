import 'package:pulumi/pulumi.dart' as pulumi;

import 'fqdn_outbound_rule_response.dart';
import 'managed_network_provision_status_response.dart';
import 'private_endpoint_outbound_rule_response.dart';
import 'service_tag_outbound_rule_response.dart';

/// Managed Network settings for a machine learning workspace.
class ManagedNetworkSettingsResponse {
  /// A flag to indicate if monitoring needs to be enabled for the managed network.
  final pulumi.Input<bool?>? enableNetworkMonitor;

  /// Public IP address assigned to the Azure Firewall.
  final pulumi.Input<String> firewallPublicIpAddress;

  /// Firewall Sku used for FQDN Rules
  final pulumi.Input<String?>? firewallSku;

  /// Isolation mode for the managed network of a machine learning workspace.
  final pulumi.Input<String?>? isolationMode;

  /// The Kind of the managed network. Users can switch from V1 to V2 for granular access controls, but cannot switch back to V1 once V2 is enabled.
  final pulumi.Input<String?>? managedNetworkKind;
  final pulumi.Input<String> networkId;

  /// Dictionary of &lt;OutboundRule&gt;
  final pulumi.Input<Map<String, dynamic>?>? outboundRules;

  /// Status of the Provisioning for the managed network of a machine learning workspace.
  final pulumi.Input<ManagedNetworkProvisionStatusResponse?>? status;

  /// Creates a new [ManagedNetworkSettingsResponse].
  /// [enableNetworkMonitor] A flag to indicate if monitoring needs to be enabled for the managed network.
  /// [firewallPublicIpAddress] Public IP address assigned to the Azure Firewall.
  /// [firewallSku] Firewall Sku used for FQDN Rules
  /// [isolationMode] Isolation mode for the managed network of a machine learning workspace.
  /// [managedNetworkKind] The Kind of the managed network. Users can switch from V1 to V2 for granular access controls, but cannot switch back to V1 once V2 is enabled.
  /// [networkId] Required.
  /// [outboundRules] Dictionary of &lt;OutboundRule&gt;
  /// [status] Status of the Provisioning for the managed network of a machine learning workspace.
  new({
    pulumi.Input<bool?>? enableNetworkMonitor,
    required this.firewallPublicIpAddress,
    this.firewallSku,
    this.isolationMode,
    this.managedNetworkKind,
    required this.networkId,
    this.outboundRules,
    this.status,
  }) : enableNetworkMonitor =
           enableNetworkMonitor ?? pulumi.Input.fromValue(false);

  /// Typed view of [outboundRules].
  pulumi.Output<Map<String, ManagedNetworkSettingsResponseOutboundRulesUnion>?>?
  get outboundRulesValue => outboundRules
      ?.toOutput()
      .apply<Map<String, ManagedNetworkSettingsResponseOutboundRulesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              Map<String, ManagedNetworkSettingsResponseOutboundRulesUnion>
            >(
              value,
              (items) => pulumi
                  .decodeMap<ManagedNetworkSettingsResponseOutboundRulesUnion>(
                    items,
                    ManagedNetworkSettingsResponseOutboundRulesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableNetworkMonitor': ?enableNetworkMonitor,
      'firewallPublicIpAddress': firewallPublicIpAddress,
      'firewallSku': ?firewallSku,
      'isolationMode': ?isolationMode,
      'managedNetworkKind': ?managedNetworkKind,
      'networkId': networkId,
      'outboundRules': ?outboundRules,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNetworkProvisionStatusResponse,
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
      firewallPublicIpAddress: pulumi.decodeInput(
        map['firewallPublicIpAddress'],
        pulumi.decodeString,
      ),
      firewallSku: pulumi.decodeOptionalInput(
        map['firewallSku'],
        pulumi.decodeString,
      ),
      isolationMode: pulumi.decodeOptionalInput(
        map['isolationMode'],
        pulumi.decodeString,
      ),
      managedNetworkKind: pulumi.decodeOptionalInput(
        map['managedNetworkKind'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeString),
      outboundRules: pulumi.decodeOptionalInput(
        map['outboundRules'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ManagedNetworkProvisionStatusResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ManagedNetworkSettingsResponseOutboundRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ManagedNetworkSettingsResponseOutboundRulesUnion item => item,
    FqdnOutboundRuleResponse item =>
      ManagedNetworkSettingsResponseOutboundRulesUnionAsFqdnOutboundRuleResponse(
        item,
      ),
    PrivateEndpointOutboundRuleResponse item =>
      ManagedNetworkSettingsResponseOutboundRulesUnionAsPrivateEndpointOutboundRuleResponse(
        item,
      ),
    ServiceTagOutboundRuleResponse item =>
      ManagedNetworkSettingsResponseOutboundRulesUnionAsServiceTagOutboundRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ManagedNetworkSettingsResponseOutboundRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ManagedNetworkSettingsResponseOutboundRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FQDN' =>
      ManagedNetworkSettingsResponseOutboundRulesUnionAsFqdnOutboundRuleResponse(
        FqdnOutboundRuleResponse.fromMap(map),
      ),
    'PrivateEndpoint' =>
      ManagedNetworkSettingsResponseOutboundRulesUnionAsPrivateEndpointOutboundRuleResponse(
        PrivateEndpointOutboundRuleResponse.fromMap(map),
      ),
    'ServiceTag' =>
      ManagedNetworkSettingsResponseOutboundRulesUnionAsServiceTagOutboundRuleResponse(
        ServiceTagOutboundRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ManagedNetworkSettingsResponseOutboundRulesUnion discriminator',
    ),
  };
}

final class const ManagedNetworkSettingsResponseOutboundRulesUnionAsFqdnOutboundRuleResponse(
  final FqdnOutboundRuleResponse value,
) extends ManagedNetworkSettingsResponseOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FQDN', ...value.toMap()};
}

final class const ManagedNetworkSettingsResponseOutboundRulesUnionAsPrivateEndpointOutboundRuleResponse(
  final PrivateEndpointOutboundRuleResponse value,
) extends ManagedNetworkSettingsResponseOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrivateEndpoint', ...value.toMap()};
}

final class const ManagedNetworkSettingsResponseOutboundRulesUnionAsServiceTagOutboundRuleResponse(
  final ServiceTagOutboundRuleResponse value,
) extends ManagedNetworkSettingsResponseOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceTag', ...value.toMap()};
}
