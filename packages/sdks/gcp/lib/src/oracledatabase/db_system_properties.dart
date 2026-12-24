// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_system_properties_data_collection_options.dart';
import 'db_system_properties_db_home.dart';
import 'db_system_properties_db_system_options.dart';
import 'db_system_properties_time_zone.dart';

class const DbSystemProperties({
  /// The number of CPU cores to enable for the DbSystem.
  required final pulumi.Input<int> computeCount,

  /// The compute model of the DbSystem.
  /// Possible values:
  /// ECPU
  /// OCPU
  final pulumi.Input<String?>? computeModel,

  /// Data collection options for DbSystem.
  /// Structure is documented below.
  final pulumi.Input<DbSystemPropertiesDataCollectionOptions?>?
  dataCollectionOptions,

  /// The data storage size in GB that is currently available to DbSystems.
  final pulumi.Input<int?>? dataStorageSizeGb,

  /// The database edition of the DbSystem.
  /// Possible values:
  /// STANDARD_EDITION
  /// ENTERPRISE_EDITION
  /// ENTERPRISE_EDITION_HIGH_PERFORMANCE
  required final pulumi.Input<String> databaseEdition,

  /// Details of the Database Home resource.
  /// Structure is documented below.
  final pulumi.Input<DbSystemPropertiesDbHome?>? dbHome,

  /// Details of the DbSystem Options.
  /// Structure is documented below.
  final pulumi.Input<DbSystemPropertiesDbSystemOptions?>? dbSystemOptions,

  /// The host domain name of the DbSystem.
  final pulumi.Input<String?>? domain,

  /// (Output)
  /// The hostname of the DbSystem.
  final pulumi.Input<String?>? hostname,

  /// Prefix for DB System host names.
  final pulumi.Input<String?>? hostnamePrefix,

  /// The initial data storage size in GB.
  required final pulumi.Input<int> initialDataStorageSizeGb,

  /// The license model of the DbSystem.
  /// Possible values:
  /// LICENSE_INCLUDED
  /// BRING_YOUR_OWN_LICENSE
  required final pulumi.Input<String> licenseModel,

  /// (Output)
  /// State of the DbSystem.
  /// Possible values:
  /// PROVISIONING
  /// AVAILABLE
  /// UPDATING
  /// TERMINATING
  /// TERMINATED
  /// FAILED
  /// MIGRATED
  /// MAINTENANCE_IN_PROGRESS
  /// NEEDS_ATTENTION
  /// UPGRADING
  final pulumi.Input<String?>? lifecycleState,

  /// The memory size in GB.
  final pulumi.Input<int?>? memorySizeGb,

  /// The number of nodes in the DbSystem.
  final pulumi.Input<int?>? nodeCount,

  /// (Output)
  /// OCID of the DbSystem.
  final pulumi.Input<String?>? ocid,

  /// The private IP address of the DbSystem.
  final pulumi.Input<String?>? privateIp,

  /// The reco/redo storage size in GB.
  final pulumi.Input<int?>? recoStorageSizeGb,

  /// Shape of DB System.
  required final pulumi.Input<String> shape,

  /// SSH public keys to be stored with the DbSystem.
  required final pulumi.Input<List<String>> sshPublicKeys,

  /// Represents a time zone from the
  /// [IANA Time Zone Database](https://www.iana.org/time-zones).
  /// Structure is documented below.
  final pulumi.Input<DbSystemPropertiesTimeZone?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeCount': computeCount,
      'computeModel': ?computeModel,
      'dataCollectionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DbSystemPropertiesDataCollectionOptions,
            Map<String, dynamic>
          >(dataCollectionOptions, (value) => value.toMap()),
      'dataStorageSizeGb': ?dataStorageSizeGb,
      'databaseEdition': databaseEdition,
      'dbHome':
          ?pulumi.Input.mapOptionalInputValue<
            DbSystemPropertiesDbHome,
            Map<String, dynamic>
          >(dbHome, (value) => value.toMap()),
      'dbSystemOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DbSystemPropertiesDbSystemOptions,
            Map<String, dynamic>
          >(dbSystemOptions, (value) => value.toMap()),
      'domain': ?domain,
      'hostname': ?hostname,
      'hostnamePrefix': ?hostnamePrefix,
      'initialDataStorageSizeGb': initialDataStorageSizeGb,
      'licenseModel': licenseModel,
      'lifecycleState': ?lifecycleState,
      'memorySizeGb': ?memorySizeGb,
      'nodeCount': ?nodeCount,
      'ocid': ?ocid,
      'privateIp': ?privateIp,
      'recoStorageSizeGb': ?recoStorageSizeGb,
      'shape': shape,
      'sshPublicKeys': sshPublicKeys,
      'timeZone':
          ?pulumi.Input.mapOptionalInputValue<
            DbSystemPropertiesTimeZone,
            Map<String, dynamic>
          >(timeZone, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeCount: pulumi.decodeInput(map['computeCount'], pulumi.decodeInt),
      computeModel: pulumi.decodeOptionalInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      dataCollectionOptions: pulumi.decodeOptionalObjectInput(
        map['dataCollectionOptions'],
        DbSystemPropertiesDataCollectionOptions.fromMap,
      ),
      dataStorageSizeGb: pulumi.decodeOptionalInput(
        map['dataStorageSizeGb'],
        pulumi.decodeInt,
      ),
      databaseEdition: pulumi.decodeInput(
        map['databaseEdition'],
        pulumi.decodeString,
      ),
      dbHome: pulumi.decodeOptionalObjectInput(
        map['dbHome'],
        DbSystemPropertiesDbHome.fromMap,
      ),
      dbSystemOptions: pulumi.decodeOptionalObjectInput(
        map['dbSystemOptions'],
        DbSystemPropertiesDbSystemOptions.fromMap,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      hostnamePrefix: pulumi.decodeOptionalInput(
        map['hostnamePrefix'],
        pulumi.decodeString,
      ),
      initialDataStorageSizeGb: pulumi.decodeInput(
        map['initialDataStorageSizeGb'],
        pulumi.decodeInt,
      ),
      licenseModel: pulumi.decodeInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptionalInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      memorySizeGb: pulumi.decodeOptionalInput(
        map['memorySizeGb'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      privateIp: pulumi.decodeOptionalInput(
        map['privateIp'],
        pulumi.decodeString,
      ),
      recoStorageSizeGb: pulumi.decodeOptionalInput(
        map['recoStorageSizeGb'],
        pulumi.decodeInt,
      ),
      shape: pulumi.decodeInput(map['shape'], pulumi.decodeString),
      sshPublicKeys: pulumi.decodeInput(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeOptionalObjectInput(
        map['timeZone'],
        DbSystemPropertiesTimeZone.fromMap,
      ),
    );
  }
}
