import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_set_resource_settings_response.dart';
import 'disk_encryption_set_resource_settings_response.dart';
import 'key_vault_resource_settings_response.dart';
import 'load_balancer_resource_settings_response.dart';
import 'move_resource_dependency_override_response.dart';
import 'move_resource_dependency_response.dart';
import 'move_resource_properties_response_errors.dart';
import 'move_resource_properties_response_move_status.dart';
import 'network_interface_resource_settings_response.dart';
import 'network_security_group_resource_settings_response.dart';
import 'public_ipaddress_resource_settings_response.dart';
import 'resource_group_resource_settings_response.dart';
import 'sql_database_resource_settings_response.dart';
import 'sql_elastic_pool_resource_settings_response.dart';
import 'sql_server_resource_settings_response.dart';
import 'virtual_machine_resource_settings_response.dart';
import 'virtual_network_resource_settings_response.dart';

/// Defines the move resource properties.
class const MoveResourcePropertiesResponse({
  /// Gets or sets the move resource dependencies.
  required final pulumi.Input<List<MoveResourceDependencyResponse>> dependsOn,

  /// Gets or sets the move resource dependencies overrides.
  final pulumi.Input<List<MoveResourceDependencyOverrideResponse>?>?
  dependsOnOverrides,

  /// Defines the move resource errors.
  required final pulumi.Input<MoveResourcePropertiesResponseErrors> errors,

  /// Gets or sets the existing target ARM Id of the resource.
  final pulumi.Input<String?>? existingTargetId,

  /// Gets a value indicating whether the resolve action is required over the move collection.
  required final pulumi.Input<bool> isResolveRequired,

  /// Defines the move resource status.
  required final pulumi.Input<MoveResourcePropertiesResponseMoveStatus>
  moveStatus,

  /// Defines the provisioning states.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the resource settings.
  final pulumi.Input<dynamic>? resourceSettings,

  /// Gets or sets the Source ARM Id of the resource.
  required final pulumi.Input<String> sourceId,

  /// Gets or sets the source resource settings.
  required final pulumi.Input<dynamic> sourceResourceSettings,

  /// Gets or sets the Target ARM Id of the resource.
  required final pulumi.Input<String> targetId,
}) {
  /// Typed view of [resourceSettings].
  pulumi.Output<MoveResourcePropertiesResponseResourceSettingsUnion?>?
  get resourceSettingsValue => switch (resourceSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        MoveResourcePropertiesResponseResourceSettingsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : MoveResourcePropertiesResponseResourceSettingsUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [sourceResourceSettings].
  pulumi.Output<MoveResourcePropertiesResponseSourceResourceSettingsUnion>
  get sourceResourceSettingsValue =>
      pulumi.decodeUnionInput<
        MoveResourcePropertiesResponseSourceResourceSettingsUnion
      >(
        sourceResourceSettings,
        MoveResourcePropertiesResponseSourceResourceSettingsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOn':
          pulumi.Input.mapInputValue<
            List<MoveResourceDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  MoveResourceDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dependsOnOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<MoveResourceDependencyOverrideResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOnOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  MoveResourceDependencyOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errors':
          pulumi.Input.mapInputValue<
            MoveResourcePropertiesResponseErrors,
            Map<String, dynamic>
          >(errors, (value) => value.toMap()),
      'existingTargetId': ?existingTargetId,
      'isResolveRequired': isResolveRequired,
      'moveStatus':
          pulumi.Input.mapInputValue<
            MoveResourcePropertiesResponseMoveStatus,
            Map<String, dynamic>
          >(moveStatus, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'resourceSettings': ?resourceSettings,
      'sourceId': sourceId,
      'sourceResourceSettings': sourceResourceSettings,
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOn: pulumi.decodeInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(
          value,
          MoveResourceDependencyResponse.fromMap,
        ),
      ),
      dependsOnOverrides: pulumi.decodeOptionalInput(
        map['dependsOnOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          MoveResourceDependencyOverrideResponse.fromMap,
        ),
      ),
      errors: pulumi.decodeObjectInput(
        map['errors'],
        MoveResourcePropertiesResponseErrors.fromMap,
      ),
      existingTargetId: pulumi.decodeOptionalInput(
        map['existingTargetId'],
        pulumi.decodeString,
      ),
      isResolveRequired: pulumi.decodeInput(
        map['isResolveRequired'],
        pulumi.decodeBool,
      ),
      moveStatus: pulumi.decodeObjectInput(
        map['moveStatus'],
        MoveResourcePropertiesResponseMoveStatus.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceSettings: pulumi.decodeOptionalInput(
        map['resourceSettings'],
        (value) => value,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      sourceResourceSettings: pulumi.decodeInput(
        map['sourceResourceSettings'],
        (value) => value,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'resourceType' wire property.
sealed class MoveResourcePropertiesResponseResourceSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MoveResourcePropertiesResponseResourceSettingsUnion item => item,
    AvailabilitySetResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsAvailabilitySetResourceSettingsResponse(
        item,
      ),
    DiskEncryptionSetResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsDiskEncryptionSetResourceSettingsResponse(
        item,
      ),
    VirtualMachineResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsVirtualMachineResourceSettingsResponse(
        item,
      ),
    KeyVaultResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsKeyVaultResourceSettingsResponse(
        item,
      ),
    LoadBalancerResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsLoadBalancerResourceSettingsResponse(
        item,
      ),
    NetworkInterfaceResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsNetworkInterfaceResourceSettingsResponse(
        item,
      ),
    NetworkSecurityGroupResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsNetworkSecurityGroupResourceSettingsResponse(
        item,
      ),
    PublicIPAddressResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsPublicIPAddressResourceSettingsResponse(
        item,
      ),
    VirtualNetworkResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsVirtualNetworkResourceSettingsResponse(
        item,
      ),
    SqlServerResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsSqlServerResourceSettingsResponse(
        item,
      ),
    SqlDatabaseResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsSqlDatabaseResourceSettingsResponse(
        item,
      ),
    SqlElasticPoolResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsSqlElasticPoolResourceSettingsResponse(
        item,
      ),
    ResourceGroupResourceSettingsResponse item =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsResourceGroupResourceSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MoveResourcePropertiesResponseResourceSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MoveResourcePropertiesResponseResourceSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resourceType']) {
    'Microsoft.Compute/availabilitySets' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsAvailabilitySetResourceSettingsResponse(
        AvailabilitySetResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Compute/diskEncryptionSets' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsDiskEncryptionSetResourceSettingsResponse(
        DiskEncryptionSetResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Compute/virtualMachines' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsVirtualMachineResourceSettingsResponse(
        VirtualMachineResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.KeyVault/vaults' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsKeyVaultResourceSettingsResponse(
        KeyVaultResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/loadBalancers' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsLoadBalancerResourceSettingsResponse(
        LoadBalancerResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/networkInterfaces' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsNetworkInterfaceResourceSettingsResponse(
        NetworkInterfaceResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/networkSecurityGroups' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsNetworkSecurityGroupResourceSettingsResponse(
        NetworkSecurityGroupResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/publicIPAddresses' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsPublicIPAddressResourceSettingsResponse(
        PublicIPAddressResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/virtualNetworks' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsVirtualNetworkResourceSettingsResponse(
        VirtualNetworkResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Sql/servers' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsSqlServerResourceSettingsResponse(
        SqlServerResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Sql/servers/databases' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsSqlDatabaseResourceSettingsResponse(
        SqlDatabaseResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Sql/servers/elasticPools' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsSqlElasticPoolResourceSettingsResponse(
        SqlElasticPoolResourceSettingsResponse.fromMap(map),
      ),
    'resourceGroups' =>
      MoveResourcePropertiesResponseResourceSettingsUnionAsResourceGroupResourceSettingsResponse(
        ResourceGroupResourceSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MoveResourcePropertiesResponseResourceSettingsUnion discriminator',
    ),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsAvailabilitySetResourceSettingsResponse(
  final AvailabilitySetResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/availabilitySets',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsDiskEncryptionSetResourceSettingsResponse(
  final DiskEncryptionSetResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/diskEncryptionSets',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsVirtualMachineResourceSettingsResponse(
  final VirtualMachineResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/virtualMachines',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsKeyVaultResourceSettingsResponse(
  final KeyVaultResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.KeyVault/vaults',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsLoadBalancerResourceSettingsResponse(
  final LoadBalancerResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/loadBalancers',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsNetworkInterfaceResourceSettingsResponse(
  final NetworkInterfaceResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/networkInterfaces',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsNetworkSecurityGroupResourceSettingsResponse(
  final NetworkSecurityGroupResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/networkSecurityGroups',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsPublicIPAddressResourceSettingsResponse(
  final PublicIPAddressResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/publicIPAddresses',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsVirtualNetworkResourceSettingsResponse(
  final VirtualNetworkResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/virtualNetworks',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsSqlServerResourceSettingsResponse(
  final SqlServerResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsSqlDatabaseResourceSettingsResponse(
  final SqlDatabaseResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers/databases',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsSqlElasticPoolResourceSettingsResponse(
  final SqlElasticPoolResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers/elasticPools',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseResourceSettingsUnionAsResourceGroupResourceSettingsResponse(
  final ResourceGroupResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'resourceGroups',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resourceType' wire property.
sealed class MoveResourcePropertiesResponseSourceResourceSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MoveResourcePropertiesResponseSourceResourceSettingsUnion item => item,
    AvailabilitySetResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsAvailabilitySetResourceSettingsResponse(
        item,
      ),
    DiskEncryptionSetResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsDiskEncryptionSetResourceSettingsResponse(
        item,
      ),
    VirtualMachineResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsVirtualMachineResourceSettingsResponse(
        item,
      ),
    KeyVaultResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsKeyVaultResourceSettingsResponse(
        item,
      ),
    LoadBalancerResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsLoadBalancerResourceSettingsResponse(
        item,
      ),
    NetworkInterfaceResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsNetworkInterfaceResourceSettingsResponse(
        item,
      ),
    NetworkSecurityGroupResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsNetworkSecurityGroupResourceSettingsResponse(
        item,
      ),
    PublicIPAddressResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsPublicIPAddressResourceSettingsResponse(
        item,
      ),
    VirtualNetworkResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsVirtualNetworkResourceSettingsResponse(
        item,
      ),
    SqlServerResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlServerResourceSettingsResponse(
        item,
      ),
    SqlDatabaseResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlDatabaseResourceSettingsResponse(
        item,
      ),
    SqlElasticPoolResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlElasticPoolResourceSettingsResponse(
        item,
      ),
    ResourceGroupResourceSettingsResponse item =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsResourceGroupResourceSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MoveResourcePropertiesResponseSourceResourceSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MoveResourcePropertiesResponseSourceResourceSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resourceType']) {
    'Microsoft.Compute/availabilitySets' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsAvailabilitySetResourceSettingsResponse(
        AvailabilitySetResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Compute/diskEncryptionSets' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsDiskEncryptionSetResourceSettingsResponse(
        DiskEncryptionSetResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Compute/virtualMachines' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsVirtualMachineResourceSettingsResponse(
        VirtualMachineResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.KeyVault/vaults' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsKeyVaultResourceSettingsResponse(
        KeyVaultResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/loadBalancers' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsLoadBalancerResourceSettingsResponse(
        LoadBalancerResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/networkInterfaces' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsNetworkInterfaceResourceSettingsResponse(
        NetworkInterfaceResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/networkSecurityGroups' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsNetworkSecurityGroupResourceSettingsResponse(
        NetworkSecurityGroupResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/publicIPAddresses' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsPublicIPAddressResourceSettingsResponse(
        PublicIPAddressResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Network/virtualNetworks' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsVirtualNetworkResourceSettingsResponse(
        VirtualNetworkResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Sql/servers' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlServerResourceSettingsResponse(
        SqlServerResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Sql/servers/databases' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlDatabaseResourceSettingsResponse(
        SqlDatabaseResourceSettingsResponse.fromMap(map),
      ),
    'Microsoft.Sql/servers/elasticPools' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlElasticPoolResourceSettingsResponse(
        SqlElasticPoolResourceSettingsResponse.fromMap(map),
      ),
    'resourceGroups' =>
      MoveResourcePropertiesResponseSourceResourceSettingsUnionAsResourceGroupResourceSettingsResponse(
        ResourceGroupResourceSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MoveResourcePropertiesResponseSourceResourceSettingsUnion discriminator',
    ),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsAvailabilitySetResourceSettingsResponse(
  final AvailabilitySetResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/availabilitySets',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsDiskEncryptionSetResourceSettingsResponse(
  final DiskEncryptionSetResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/diskEncryptionSets',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsVirtualMachineResourceSettingsResponse(
  final VirtualMachineResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Compute/virtualMachines',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsKeyVaultResourceSettingsResponse(
  final KeyVaultResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.KeyVault/vaults',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsLoadBalancerResourceSettingsResponse(
  final LoadBalancerResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/loadBalancers',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsNetworkInterfaceResourceSettingsResponse(
  final NetworkInterfaceResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/networkInterfaces',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsNetworkSecurityGroupResourceSettingsResponse(
  final NetworkSecurityGroupResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/networkSecurityGroups',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsPublicIPAddressResourceSettingsResponse(
  final PublicIPAddressResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/publicIPAddresses',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsVirtualNetworkResourceSettingsResponse(
  final VirtualNetworkResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Network/virtualNetworks',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlServerResourceSettingsResponse(
  final SqlServerResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlDatabaseResourceSettingsResponse(
  final SqlDatabaseResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers/databases',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsSqlElasticPoolResourceSettingsResponse(
  final SqlElasticPoolResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'Microsoft.Sql/servers/elasticPools',
    ...value.toMap(),
  };
}

final class const MoveResourcePropertiesResponseSourceResourceSettingsUnionAsResourceGroupResourceSettingsResponse(
  final ResourceGroupResourceSettingsResponse value,
) extends MoveResourcePropertiesResponseSourceResourceSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceType': 'resourceGroups',
    ...value.toMap(),
  };
}
