import 'package:pulumi/pulumi.dart' as pulumi;

import 'fqdn_outbound_rule_response.dart';
import 'managed_network_provision_status_response.dart';
import 'private_endpoint_outbound_rule_response.dart';
import 'service_tag_outbound_rule_response.dart';

class const ManagedNetworkSettingsExResponse({
  required final pulumi.Input<List<String>> changeableIsolationModes,

  /// Public IP address assigned to the Azure Firewall.
  required final pulumi.Input<String> firewallPublicIpAddress,

  /// Firewall Sku used for FQDN Rules
  final pulumi.Input<String?>? firewallSku,

  /// Isolation mode for the managed network of a cognitive services account.
  final pulumi.Input<String?>? isolationMode,

  /// The Kind of the managed network. Users can switch from V1 to V2 for granular access controls, but cannot switch back to V1 once V2 is enabled.
  final pulumi.Input<String?>? managedNetworkKind,
  required final pulumi.Input<String> networkId,

  /// Dictionary of &lt;OutboundRule&gt;
  final pulumi.Input<Map<String, dynamic>?>? outboundRules,

  /// The provisioning state of the managed network settings.
  required final pulumi.Input<String> provisioningState,

  /// Status of the Provisioning for the managed network of a cognitive services account.
  final pulumi.Input<ManagedNetworkProvisionStatusResponse?>? status,
}) {
  /// Typed view of [outboundRules].
  pulumi.Output<
    Map<String, ManagedNetworkSettingsExResponseOutboundRulesUnion>?
  >?
  get outboundRulesValue => outboundRules
      ?.toOutput()
      .apply<Map<String, ManagedNetworkSettingsExResponseOutboundRulesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              Map<String, ManagedNetworkSettingsExResponseOutboundRulesUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeMap<
                    ManagedNetworkSettingsExResponseOutboundRulesUnion
                  >(
                    items,
                    ManagedNetworkSettingsExResponseOutboundRulesUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeableIsolationModes': changeableIsolationModes,
      'firewallPublicIpAddress': firewallPublicIpAddress,
      'firewallSku': ?firewallSku,
      'isolationMode': ?isolationMode,
      'managedNetworkKind': ?managedNetworkKind,
      'networkId': networkId,
      'outboundRules': ?outboundRules,
      'provisioningState': provisioningState,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNetworkProvisionStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeableIsolationModes: pulumi.decodeInput(
        map['changeableIsolationModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ManagedNetworkProvisionStatusResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ManagedNetworkSettingsExResponseOutboundRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ManagedNetworkSettingsExResponseOutboundRulesUnion item => item,
    FqdnOutboundRuleResponse item =>
      ManagedNetworkSettingsExResponseOutboundRulesUnionAsFqdnOutboundRuleResponse(
        item,
      ),
    PrivateEndpointOutboundRuleResponse item =>
      ManagedNetworkSettingsExResponseOutboundRulesUnionAsPrivateEndpointOutboundRuleResponse(
        item,
      ),
    ServiceTagOutboundRuleResponse item =>
      ManagedNetworkSettingsExResponseOutboundRulesUnionAsServiceTagOutboundRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ManagedNetworkSettingsExResponseOutboundRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ManagedNetworkSettingsExResponseOutboundRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FQDN' =>
      ManagedNetworkSettingsExResponseOutboundRulesUnionAsFqdnOutboundRuleResponse(
        FqdnOutboundRuleResponse.fromMap(map),
      ),
    'PrivateEndpoint' =>
      ManagedNetworkSettingsExResponseOutboundRulesUnionAsPrivateEndpointOutboundRuleResponse(
        PrivateEndpointOutboundRuleResponse.fromMap(map),
      ),
    'ServiceTag' =>
      ManagedNetworkSettingsExResponseOutboundRulesUnionAsServiceTagOutboundRuleResponse(
        ServiceTagOutboundRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ManagedNetworkSettingsExResponseOutboundRulesUnion discriminator',
    ),
  };
}

final class const ManagedNetworkSettingsExResponseOutboundRulesUnionAsFqdnOutboundRuleResponse(
  final FqdnOutboundRuleResponse value,
) extends ManagedNetworkSettingsExResponseOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FQDN', ...value.toMap()};
}

final class const ManagedNetworkSettingsExResponseOutboundRulesUnionAsPrivateEndpointOutboundRuleResponse(
  final PrivateEndpointOutboundRuleResponse value,
) extends ManagedNetworkSettingsExResponseOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrivateEndpoint', ...value.toMap()};
}

final class const ManagedNetworkSettingsExResponseOutboundRulesUnionAsServiceTagOutboundRuleResponse(
  final ServiceTagOutboundRuleResponse value,
) extends ManagedNetworkSettingsExResponseOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceTag', ...value.toMap()};
}
