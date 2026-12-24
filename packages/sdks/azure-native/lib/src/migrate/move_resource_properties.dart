import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_set_resource_settings.dart';
import 'disk_encryption_set_resource_settings.dart';
import 'key_vault_resource_settings.dart';
import 'load_balancer_resource_settings.dart';
import 'move_resource_dependency_override.dart';
import 'network_interface_resource_settings.dart';
import 'network_security_group_resource_settings.dart';
import 'public_ipaddress_resource_settings.dart';
import 'resource_group_resource_settings.dart';
import 'sql_database_resource_settings.dart';
import 'sql_elastic_pool_resource_settings.dart';
import 'sql_server_resource_settings.dart';
import 'virtual_machine_resource_settings.dart';
import 'virtual_network_resource_settings.dart';

/// Defines the move resource properties.
class const MoveResourceProperties({
  /// Gets or sets the move resource dependencies overrides.
  final pulumi.Input<List<MoveResourceDependencyOverride>?>? dependsOnOverrides,

  /// Gets or sets the existing target ARM Id of the resource.
  final pulumi.Input<String?>? existingTargetId,

  /// Gets or sets the resource settings.
  final pulumi.Input<dynamic>? resourceSettings,

  /// Gets or sets the Source ARM Id of the resource.
  required final pulumi.Input<String> sourceId,
}) {
  /// Typed view of [resourceSettings].
  pulumi.Output<MoveResourcePropertiesResourceSettingsUnion?>?
  get resourceSettingsValue => switch (resourceSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<MoveResourcePropertiesResourceSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : MoveResourcePropertiesResourceSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOnOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<MoveResourceDependencyOverride>,
            List<Map<String, dynamic>>
          >(
            dependsOnOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  MoveResourceDependencyOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'existingTargetId': ?existingTargetId,
      'resourceSettings': ?resourceSettings,
      'sourceId': sourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOnOverrides: pulumi.decodeOptionalInput(
        map['dependsOnOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          MoveResourceDependencyOverride.fromMap,
        ),
      ),
      existingTargetId: pulumi.decodeOptionalInput(
        map['existingTargetId'],
        pulumi.decodeString,
      ),
      resourceSettings: pulumi.decodeOptionalInput(
        map['resourceSettings'],
        (value) => value,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'resourceType' wire property.
sealed class MoveResourcePropertiesResourceSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MoveResourcePropertiesResourceSettingsUnion item => item,
    AvailabilitySetResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsAvailabilitySetResourceSettings(
        item,
      ),
    DiskEncryptionSetResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsDiskEncryptionSetResourceSettings(
        item,
      ),
    VirtualMachineResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsVirtualMachineResourceSettings(
        item,
      ),
    KeyVaultResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsKeyVaultResourceSettings(
        item,
      ),
    LoadBalancerResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsLoadBalancerResourceSettings(
        item,
      ),
    NetworkInterfaceResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsNetworkInterfaceResourceSettings(
        item,
      ),
    NetworkSecurityGroupResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsNetworkSecurityGroupResourceSettings(
        item,
      ),
    PublicIPAddressResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsPublicIPAddressResourceSettings(
        item,
      ),
    VirtualNetworkResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsVirtualNetworkResourceSettings(
        item,
      ),
    SqlServerResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsSqlServerResourceSettings(
        item,
      ),
    SqlDatabaseResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsSqlDatabaseResourceSettings(
        item,
      ),
    SqlElasticPoolResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsSqlElasticPoolResourceSettings(
        item,
      ),
    ResourceGroupResourceSettings item =>
      MoveResourcePropertiesResourceSettingsUnionAsResourceGroupResourceSettings(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MoveResourcePropertiesResourceSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MoveResourcePropertiesResourceSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resourceType']) {
    'Microsoft.Compute/availabilitySets' =>
      MoveResourcePropertiesResourceSettingsUnionAsAvailabilitySetResourceSettings(
        AvailabilitySetResourceSettings.fromMap(map),
      ),
    'Microsoft.Compute/diskEncryptionSets' =>
      MoveResourcePropertiesResourceSettingsUnionAsDiskEncryptionSetResourceSettings(
        DiskEncryptionSetResourceSettings.fromMap(map),
      ),
    'Microsoft.Compute/virtualMachines' =>
      MoveResourcePropertiesResourceSettingsUnionAsVirtualMachineResourceSettings(
        VirtualMachineResourceSettings.fromMap(map),
      ),
    'Microsoft.KeyVault/vaults' =>
      MoveResourcePropertiesResourceSettingsUnionAsKeyVaultResourceSettings(
        KeyVaultResourceSettings.fromMap(map),
      ),
    'Microsoft.Network/loadBalancers' =>
      MoveResourcePropertiesResourceSettingsUnionAsLoadBalancerResourceSettings(
        LoadBalancerResourceSettings.fromMap(map),
      ),
    'Microsoft.Network/networkInterfaces' =>
      MoveResourcePropertiesResourceSettingsUnionAsNetworkInterfaceResourceSettings(
        NetworkInterfaceResourceSettings.fromMap(map),
      ),
    'Microsoft.Network/networkSecurityGroups' =>
      MoveResourcePropertiesResourceSettingsUnionAsNetworkSecurityGroupResourceSettings(
        NetworkSecurityGroupResourceSettings.fromMap(map),
      ),
    'Microsoft.Network/publicIPAddresses' =>
      MoveResourcePropertiesResourceSettingsUnionAsPublicIPAddressResourceSettings(
        PublicIPAddressResourceSettings.fromMap(map),
      ),
    'Microsoft.Network/virtualNetworks' =>
      MoveResourcePropertiesResourceSettingsUnionAsVirtualNetworkResourceSettings(
        VirtualNetworkResourceSettings.fromMap(map),
      ),
    'Microsoft.Sql/servers' =>
      MoveResourcePropertiesResourceSettingsUnionAsSqlServerResourceSettings(
        SqlServerResourceSettings.fromMap(map),
      ),
    'Microsoft.Sql/servers/databases' =>
      MoveResourcePropertiesResourceSettingsUnionAsSqlDatabaseResourceSettings(
        SqlDatabaseResourceSettings.fromMap(map),
      ),
    'Microsoft.Sql/servers/elasticPools' =>
      MoveResourcePropertiesResourceSettingsUnionAsSqlElasticPoolResourceSettings(
        SqlElasticPoolResourceSettings.fromMap(map),
      ),
    'resourceGroups' =>
      MoveResourcePropertiesResourceSettingsUnionAsResourceGroupResourceSettings(
        ResourceGroupResourceSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MoveResourcePropertiesResourceSettingsUnion discriminator',
    ),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsAvailabilitySetResourceSettings(
  final AvailabilitySetResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/availabilitySets',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsDiskEncryptionSetResourceSettings(
  final DiskEncryptionSetResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/diskEncryptionSets',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsVirtualMachineResourceSettings(
  final VirtualMachineResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/virtualMachines',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsKeyVaultResourceSettings(
  final KeyVaultResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.KeyVault/vaults',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsLoadBalancerResourceSettings(
  final LoadBalancerResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/loadBalancers',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsNetworkInterfaceResourceSettings(
  final NetworkInterfaceResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/networkInterfaces',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsNetworkSecurityGroupResourceSettings(
  final NetworkSecurityGroupResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/networkSecurityGroups',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsPublicIPAddressResourceSettings(
  final PublicIPAddressResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/publicIPAddresses',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsVirtualNetworkResourceSettings(
  final VirtualNetworkResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/virtualNetworks',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsSqlServerResourceSettings(
  final SqlServerResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsSqlDatabaseResourceSettings(
  final SqlDatabaseResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers/databases',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsSqlElasticPoolResourceSettings(
  final SqlElasticPoolResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers/elasticPools',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResourceSettingsUnionAsResourceGroupResourceSettings(
  final ResourceGroupResourceSettings value,
) extends MoveResourcePropertiesResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'resourceGroups',
    ...value.toMap(),
  };
}
