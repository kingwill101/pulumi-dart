// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'static_web_app_basic_auth.dart';
import 'static_web_app_identity.dart';

/// {@template pulumi_appservice_static_web_app_static_web_app_args_doc}
/// The set of arguments for StaticWebApp.
/// {@endtemplate}
/// {@macro pulumi_appservice_static_web_app_static_web_app_args_doc}
class const StaticWebAppArgs({
  /// A key-value pair of App Settings.
  ///
  /// &gt; **Note:** If using the `apiKey` to deploy a Static Web App from a CI/CD pipeline or other source, `repositoryBranch` and `repositoryUrl` will get updated in Azure, but it is not possible to set `repositoryToken` in that case. Use a `lifecycle` block to `ignoreChanges` for `repositoryBranch` and`repositoryUrl` if that is your deployment scenario.
  final pulumi.Input<Map<String, String>?>? appSettings,

  /// A `basicAuth` block as defined below.
  final pulumi.Input<StaticWebAppBasicAuth?>? basicAuth,

  /// Should changes to the configuration file be permitted. Defaults to `true`.
  final pulumi.Input<bool?>? configurationFileChangesEnabled,

  /// An `identity` block as defined below.
  final pulumi.Input<StaticWebAppIdentity?>? identity,

  /// The Azure Region where the Static Web App should exist. Changing this forces a new Static Web App to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Static Web App. Changing this forces a new Static Web App to be created.
  final pulumi.Input<String?>? name,

  /// Are Preview (Staging) environments enabled. Defaults to `true`.
  final pulumi.Input<bool?>? previewEnvironmentsEnabled,

  /// Should public network access be enabled for the Static Web App. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// Repository branch to use for the Static Web App. `repositoryUrl` and `repositoryToken` must also be set.
  final pulumi.Input<String?>? repositoryBranch,

  /// Repository Token with `admin` privileges to use for the Static Web App. `repositoryBranch` and `repositoryUrl` must also be set.
  final pulumi.Input<String?>? repositoryToken,

  /// Repository URL to use for the Static Web App. `repositoryBranch` and `repositoryToken` must also be set.
  final pulumi.Input<String?>? repositoryUrl,

  /// The name of the Resource Group where the Static Web App should exist. Changing this forces a new Static Web App to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the SKU size of the Static Web App. Possible values are `Free` or `Standard`. Defaults to `Free`.
  final pulumi.Input<String?>? skuSize,

  /// Specifies the SKU tier of the Static Web App. Possible values are `Free` or `Standard`. Defaults to `Free`.
  final pulumi.Input<String?>? skuTier,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSettings': ?appSettings,
      'basicAuth':
          ?pulumi.Input.mapOptionalInputValue<
            StaticWebAppBasicAuth,
            Map<String, dynamic>
          >(basicAuth, (value) => value.toMap()),
      'configurationFileChangesEnabled': ?configurationFileChangesEnabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            StaticWebAppIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'previewEnvironmentsEnabled': ?previewEnvironmentsEnabled,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'repositoryBranch': ?repositoryBranch,
      'repositoryToken': ?repositoryToken,
      'repositoryUrl': ?repositoryUrl,
      'resourceGroupName': resourceGroupName,
      'skuSize': ?skuSize,
      'skuTier': ?skuTier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSettings: pulumi.decodeOptionalInput(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      basicAuth: pulumi.decodeOptionalObjectInput(
        map['basicAuth'],
        StaticWebAppBasicAuth.fromMap,
      ),
      configurationFileChangesEnabled: pulumi.decodeOptionalInput(
        map['configurationFileChangesEnabled'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        StaticWebAppIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      previewEnvironmentsEnabled: pulumi.decodeOptionalInput(
        map['previewEnvironmentsEnabled'],
        pulumi.decodeBool,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      repositoryBranch: pulumi.decodeOptionalInput(
        map['repositoryBranch'],
        pulumi.decodeString,
      ),
      repositoryToken: pulumi.decodeOptionalInput(
        map['repositoryToken'],
        pulumi.decodeString,
      ),
      repositoryUrl: pulumi.decodeOptionalInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuSize: pulumi.decodeOptionalInput(map['skuSize'], pulumi.decodeString),
      skuTier: pulumi.decodeOptionalInput(map['skuTier'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
