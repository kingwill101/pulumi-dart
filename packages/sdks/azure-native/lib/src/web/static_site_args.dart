// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'sku_description.dart';
import 'staging_environment_policy.dart';
import 'static_site_build_properties.dart';
import 'static_site_template_options.dart';

/// {@template pulumi_web_static_site_args_doc}
/// The set of arguments for StaticSite.
/// {@endtemplate}
/// {@macro pulumi_web_static_site_args_doc}
class const StaticSiteArgs({
  /// &lt;code&gt;false&lt;/code&gt; if config file is locked for this static web app; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? allowConfigFileUpdates,

  /// The target branch in the repository.
  final pulumi.Input<String?>? branch,

  /// Build properties to configure on the repository.
  final pulumi.Input<StaticSiteBuildProperties?>? buildProperties,

  /// State indicating the status of the enterprise grade CDN serving traffic to the static web app.
  final pulumi.Input<dynamic>? enterpriseGradeCdnStatus,

  /// Managed service identity.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the static site.
  final pulumi.Input<String?>? name,

  /// The provider that submitted the last deployment to the primary environment of the static site.
  final pulumi.Input<String?>? provider,

  /// State indicating whether public traffic are allowed or not for a static web app. Allowed Values: 'Enabled', 'Disabled' or an empty string.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// A user's github repository token. This is used to setup the Github Actions workflow file and API secrets.
  final pulumi.Input<String?>? repositoryToken,

  /// URL for the repository of the static site.
  final pulumi.Input<String?>? repositoryUrl,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Description of a SKU for a scalable resource.
  final pulumi.Input<SkuDescription?>? sku,

  /// State indicating whether staging environments are allowed or not allowed for a static web app.
  final pulumi.Input<StagingEnvironmentPolicy?>? stagingEnvironmentPolicy,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Template options for generating a new repository.
  final pulumi.Input<StaticSiteTemplateOptions?>? templateProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowConfigFileUpdates': ?allowConfigFileUpdates,
      'branch': ?branch,
      'buildProperties':
          ?pulumi.Input.mapOptionalInputValue<
            StaticSiteBuildProperties,
            Map<String, dynamic>
          >(buildProperties, (value) => value.toMap()),
      'enterpriseGradeCdnStatus': ?enterpriseGradeCdnStatus,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'provider': ?provider,
      'publicNetworkAccess': ?publicNetworkAccess,
      'repositoryToken': ?repositoryToken,
      'repositoryUrl': ?repositoryUrl,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SkuDescription,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'stagingEnvironmentPolicy':
          ?pulumi.Input.mapOptionalInputValue<StagingEnvironmentPolicy, String>(
            stagingEnvironmentPolicy,
            (value) => value.wireValue,
          ),
      'tags': ?tags,
      'templateProperties':
          ?pulumi.Input.mapOptionalInputValue<
            StaticSiteTemplateOptions,
            Map<String, dynamic>
          >(templateProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowConfigFileUpdates: pulumi.decodeOptionalInput(
        map['allowConfigFileUpdates'],
        pulumi.decodeBool,
      ),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      buildProperties: pulumi.decodeOptionalObjectInput(
        map['buildProperties'],
        StaticSiteBuildProperties.fromMap,
      ),
      enterpriseGradeCdnStatus: pulumi.decodeOptionalInput(
        map['enterpriseGradeCdnStatus'],
        (value) => value,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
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
      sku: pulumi.decodeOptionalObjectInput(map['sku'], SkuDescription.fromMap),
      stagingEnvironmentPolicy: pulumi.decodeEnumOptionalInput(
        map['stagingEnvironmentPolicy'],
        StagingEnvironmentPolicy.fromValue,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateProperties: pulumi.decodeOptionalObjectInput(
        map['templateProperties'],
        StaticSiteTemplateOptions.fromMap,
      ),
    );
  }
}
