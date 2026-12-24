import 'package:pulumi/pulumi.dart' as pulumi;

import 'fqdn_outbound_rule.dart';
import 'managed_network_provision_status.dart';
import 'private_endpoint_outbound_rule.dart';
import 'service_tag_outbound_rule.dart';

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
  /// Typed view of [outboundRules].
  pulumi.Output<Map<String, ManagedNetworkSettingsExOutboundRulesUnion>?>?
  get outboundRulesValue => outboundRules
      ?.toOutput()
      .apply<Map<String, ManagedNetworkSettingsExOutboundRulesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              Map<String, ManagedNetworkSettingsExOutboundRulesUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeMap<ManagedNetworkSettingsExOutboundRulesUnion>(
                    items,
                    ManagedNetworkSettingsExOutboundRulesUnion.fromValue,
                  ),
            ),
      );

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

/// Typed variants selected by the 'type' wire property.
sealed class ManagedNetworkSettingsExOutboundRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ManagedNetworkSettingsExOutboundRulesUnion item => item,
    FqdnOutboundRule item =>
      ManagedNetworkSettingsExOutboundRulesUnionAsFqdnOutboundRule(item),
    PrivateEndpointOutboundRule item =>
      ManagedNetworkSettingsExOutboundRulesUnionAsPrivateEndpointOutboundRule(
        item,
      ),
    ServiceTagOutboundRule item =>
      ManagedNetworkSettingsExOutboundRulesUnionAsServiceTagOutboundRule(item),
    Map map => pulumi.decodeObject(
      map,
      ManagedNetworkSettingsExOutboundRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ManagedNetworkSettingsExOutboundRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FQDN' => ManagedNetworkSettingsExOutboundRulesUnionAsFqdnOutboundRule(
      FqdnOutboundRule.fromMap(map),
    ),
    'PrivateEndpoint' =>
      ManagedNetworkSettingsExOutboundRulesUnionAsPrivateEndpointOutboundRule(
        PrivateEndpointOutboundRule.fromMap(map),
      ),
    'ServiceTag' =>
      ManagedNetworkSettingsExOutboundRulesUnionAsServiceTagOutboundRule(
        ServiceTagOutboundRule.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ManagedNetworkSettingsExOutboundRulesUnion discriminator',
    ),
  };
}

final class const ManagedNetworkSettingsExOutboundRulesUnionAsFqdnOutboundRule(
  final FqdnOutboundRule value,
) extends ManagedNetworkSettingsExOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FQDN', ...value.toMap()};
}

final class const ManagedNetworkSettingsExOutboundRulesUnionAsPrivateEndpointOutboundRule(
  final PrivateEndpointOutboundRule value,
) extends ManagedNetworkSettingsExOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrivateEndpoint', ...value.toMap()};
}

final class const ManagedNetworkSettingsExOutboundRulesUnionAsServiceTagOutboundRule(
  final ServiceTagOutboundRule value,
) extends ManagedNetworkSettingsExOutboundRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceTag', ...value.toMap()};
}
