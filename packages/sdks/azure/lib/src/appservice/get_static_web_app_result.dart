// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_static_web_app_basic_auth.dart';
import 'get_static_web_app_identity.dart';

/// Result data returned by getStaticWebApp.
class const GetStaticWebAppResult({
  /// The API key of this Static Web App, which is used for later interacting with this Static Web App from other clients, e.g. GitHub Action.
  final String? apiKey,

  /// The map of key-value pairs of App Settings for the Static Web App.
  final Map<String, String>? appSettings,

  /// A `basicAuth` block as defined below.
  final List<GetStaticWebAppBasicAuth>? basicAuths,

  /// Are changes to the configuration file permitted.
  final bool? configurationFileChangesEnabled,

  /// The default host name of the Static Web App.
  final String? defaultHostName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetStaticWebAppIdentity>? identities,

  /// The Azure region in which this Static Web App exists.
  final String? location,
  final String? name,

  /// Are Preview (Staging) environments enabled.
  final bool? previewEnvironmentsEnabled,

  /// Should public network access be enabled for the Static Web App.
  final bool? publicNetworkAccessEnabled,

  /// Repository branch of the Static Web App.
  final String? repositoryBranch,

  /// Repository URL of the Static Web App.
  final String? repositoryUrl,
  final String? resourceGroupName,

  /// The SKU size of the Static Web App.
  final String? skuSize,

  /// The SKU tier of the Static Web App.
  final String? skuTier,

  /// The mapping of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'appSettings': ?appSettings,
      'basicAuths': ?switch (basicAuths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStaticWebAppBasicAuth,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'configurationFileChangesEnabled': ?configurationFileChangesEnabled,
      'defaultHostName': ?defaultHostName,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStaticWebAppIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'previewEnvironmentsEnabled': ?previewEnvironmentsEnabled,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'repositoryBranch': ?repositoryBranch,
      'repositoryUrl': ?repositoryUrl,
      'resourceGroupName': ?resourceGroupName,
      'skuSize': ?skuSize,
      'skuTier': ?skuTier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptional(map['apiKey'], pulumi.decodeString),
      appSettings: pulumi.decodeOptional(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      basicAuths: pulumi.decodeOptional(
        map['basicAuths'],
        (value) =>
            pulumi.decodeObjectList(value, GetStaticWebAppBasicAuth.fromMap),
      ),
      configurationFileChangesEnabled: pulumi.decodeOptional(
        map['configurationFileChangesEnabled'],
        pulumi.decodeBool,
      ),
      defaultHostName: pulumi.decodeOptional(
        map['defaultHostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetStaticWebAppIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      previewEnvironmentsEnabled: pulumi.decodeOptional(
        map['previewEnvironmentsEnabled'],
        pulumi.decodeBool,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      repositoryBranch: pulumi.decodeOptional(
        map['repositoryBranch'],
        pulumi.decodeString,
      ),
      repositoryUrl: pulumi.decodeOptional(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuSize: pulumi.decodeOptional(map['skuSize'], pulumi.decodeString),
      skuTier: pulumi.decodeOptional(map['skuTier'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
