// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_master_sites_controller_args_doc}
/// The set of arguments for MasterSitesController.
/// {@endtemplate}
/// {@macro pulumi_offazure_master_sites_controller_args_doc}
class const MasterSitesControllerArgs({
  /// Gets or sets a value indicating whether multiple sites per site type are
  /// allowed.
  final pulumi.Input<bool?>? allowMultipleSites,

  /// Gets or sets a value for customer storage account ARM id.
  final pulumi.Input<String?>? customerStorageAccountArmId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Gets or sets the state of public network access.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name
  final pulumi.Input<String?>? siteName,

  /// Gets or sets the sites that are a part of Master Site.
  /// The key
  /// should contain the Site ARM name.
  final pulumi.Input<List<String>?>? sites,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowMultipleSites': ?allowMultipleSites,
      'customerStorageAccountArmId': ?customerStorageAccountArmId,
      'location': ?location,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'siteName': ?siteName,
      'sites': ?sites,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowMultipleSites: pulumi.decodeOptionalInput(
        map['allowMultipleSites'],
        pulumi.decodeBool,
      ),
      customerStorageAccountArmId: pulumi.decodeOptionalInput(
        map['customerStorageAccountArmId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeOptionalInput(
        map['siteName'],
        pulumi.decodeString,
      ),
      sites: pulumi.decodeOptionalInput(
        map['sites'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
