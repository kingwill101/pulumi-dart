// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stop_on_disconnect_configuration.dart';

/// {@template pulumi_devcenter_pool_args_doc}
/// The set of arguments for Pool.
/// {@endtemplate}
/// {@macro pulumi_devcenter_pool_args_doc}
class const PoolArgs({
  /// Name of a Dev Box definition in parent Project of this Pool
  required final pulumi.Input<String> devBoxDefinitionName,

  /// The display name of the pool.
  final pulumi.Input<String?>? displayName,

  /// Specifies the license type indicating the caller has already acquired licenses for the Dev Boxes that will be created.
  required final pulumi.Input<dynamic> licenseType,

  /// Indicates whether owners of Dev Boxes in this pool are added as local administrators on the Dev Box.
  required final pulumi.Input<dynamic> localAdministrator,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The regions of the managed virtual network (required when managedNetworkType is Managed).
  final pulumi.Input<List<String>?>? managedVirtualNetworkRegions,

  /// Name of a Network Connection in parent Project of this Pool
  required final pulumi.Input<String> networkConnectionName,

  /// Name of the pool.
  final pulumi.Input<String?>? poolName,

  /// The name of the project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Indicates whether Dev Boxes in this pool are created with single sign on enabled. The also requires that single sign on be enabled on the tenant.
  final pulumi.Input<dynamic>? singleSignOnStatus,

  /// Stop on disconnect configuration settings for Dev Boxes created in this pool.
  final pulumi.Input<StopOnDisconnectConfiguration?>? stopOnDisconnect,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Indicates whether the pool uses a Virtual Network managed by Microsoft or a customer provided network.
  final pulumi.Input<dynamic>? virtualNetworkType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devBoxDefinitionName': devBoxDefinitionName,
      'displayName': ?displayName,
      'licenseType': licenseType,
      'localAdministrator': localAdministrator,
      'location': ?location,
      'managedVirtualNetworkRegions': ?managedVirtualNetworkRegions,
      'networkConnectionName': networkConnectionName,
      'poolName': ?poolName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'singleSignOnStatus': ?singleSignOnStatus,
      'stopOnDisconnect':
          ?pulumi.Input.mapOptionalInputValue<
            StopOnDisconnectConfiguration,
            Map<String, dynamic>
          >(stopOnDisconnect, (value) => value.toMap()),
      'tags': ?tags,
      'virtualNetworkType': ?virtualNetworkType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devBoxDefinitionName: pulumi.decodeInput(
        map['devBoxDefinitionName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], (value) => value),
      localAdministrator: pulumi.decodeInput(
        map['localAdministrator'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedVirtualNetworkRegions: pulumi.decodeOptionalInput(
        map['managedVirtualNetworkRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkConnectionName: pulumi.decodeInput(
        map['networkConnectionName'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      singleSignOnStatus: pulumi.decodeOptionalInput(
        map['singleSignOnStatus'],
        (value) => value,
      ),
      stopOnDisconnect: pulumi.decodeOptionalObjectInput(
        map['stopOnDisconnect'],
        StopOnDisconnectConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkType: pulumi.decodeOptionalInput(
        map['virtualNetworkType'],
        (value) => value,
      ),
    );
  }
}
