// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_three_tier_configuration_database_server_configuration_disk_volume_configuration.dart';
import 'three_tier_virtual_instance_three_tier_configuration_database_server_configuration_virtual_machine_configuration.dart';

class const ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfiguration({
  /// The database type for the Database Server. Possible values are `DB2` and `HANA`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseType,

  /// One or more `diskVolumeConfiguration` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    List<
      ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfigurationDiskVolumeConfiguration
    >?
  >?
  diskVolumeConfigurations,

  /// The number of instances for the Database Server. Possible values are at least `1`. Changing this forces a new resource to be created.
  required final pulumi.Input<int> instanceCount,

  /// The resource ID of the Subnet for the Database Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,

  /// A `virtualMachineConfiguration` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfigurationVirtualMachineConfiguration
  >
  virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseType': ?databaseType,
      'diskVolumeConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfigurationDiskVolumeConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            diskVolumeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfigurationDiskVolumeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceCount': instanceCount,
      'subnetId': subnetId,
      'virtualMachineConfiguration':
          pulumi.Input.mapInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfigurationVirtualMachineConfiguration,
            Map<String, dynamic>
          >(virtualMachineConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      diskVolumeConfigurations: pulumi.decodeOptionalInput(
        map['diskVolumeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfigurationDiskVolumeConfiguration
              .fromMap,
        ),
      ),
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualMachineConfiguration: pulumi.decodeObjectInput(
        map['virtualMachineConfiguration'],
        ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfigurationVirtualMachineConfiguration
            .fromMap,
      ),
    );
  }
}
