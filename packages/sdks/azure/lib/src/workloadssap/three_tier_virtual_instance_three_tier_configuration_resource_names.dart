// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_three_tier_configuration_resource_names_application_server.dart';
import 'three_tier_virtual_instance_three_tier_configuration_resource_names_central_server.dart';
import 'three_tier_virtual_instance_three_tier_configuration_resource_names_database_server.dart';
import 'three_tier_virtual_instance_three_tier_configuration_resource_names_shared_storage.dart';

class const ThreeTierVirtualInstanceThreeTierConfigurationResourceNames({
  /// An `applicationServer` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServer?
  >?
  applicationServer,

  /// A `centralServer` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServer?
  >?
  centralServer,

  /// A `databaseServer` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesDatabaseServer?
  >?
  databaseServer,

  /// A `sharedStorage` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesSharedStorage?
  >?
  sharedStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationServer':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServer,
            Map<String, dynamic>
          >(applicationServer, (value) => value.toMap()),
      'centralServer':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServer,
            Map<String, dynamic>
          >(centralServer, (value) => value.toMap()),
      'databaseServer':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesDatabaseServer,
            Map<String, dynamic>
          >(databaseServer, (value) => value.toMap()),
      'sharedStorage':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesSharedStorage,
            Map<String, dynamic>
          >(sharedStorage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationServer: pulumi.decodeOptionalObjectInput(
        map['applicationServer'],
        ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServer
            .fromMap,
      ),
      centralServer: pulumi.decodeOptionalObjectInput(
        map['centralServer'],
        ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServer
            .fromMap,
      ),
      databaseServer: pulumi.decodeOptionalObjectInput(
        map['databaseServer'],
        ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesDatabaseServer
            .fromMap,
      ),
      sharedStorage: pulumi.decodeOptionalObjectInput(
        map['sharedStorage'],
        ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesSharedStorage
            .fromMap,
      ),
    );
  }
}
