// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_static_site_user_provided_function_app_for_static_site_build_args_doc}
/// The set of arguments for StaticSiteUserProvidedFunctionAppForStaticSiteBuild.
/// {@endtemplate}
/// {@macro pulumi_web_static_site_user_provided_function_app_for_static_site_build_args_doc}
class const StaticSiteUserProvidedFunctionAppForStaticSiteBuildArgs({
  /// The stage site identifier.
  required final pulumi.Input<String> environmentName,

  /// Name of the function app registered with the static site build.
  final pulumi.Input<String?>? functionAppName,

  /// The region of the function app registered with the static site
  final pulumi.Input<String?>? functionAppRegion,

  /// The resource id of the function app registered with the static site
  final pulumi.Input<String?>? functionAppResourceId,

  /// Specify &lt;code&gt;true&lt;/code&gt; to force the update of the auth configuration on the function app even if an AzureStaticWebApps provider is already configured on the function app. The default is &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? isForced,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the static site.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'functionAppName': ?functionAppName,
      'functionAppRegion': ?functionAppRegion,
      'functionAppResourceId': ?functionAppResourceId,
      'isForced': ?isForced,
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      functionAppName: pulumi.decodeOptionalInput(
        map['functionAppName'],
        pulumi.decodeString,
      ),
      functionAppRegion: pulumi.decodeOptionalInput(
        map['functionAppRegion'],
        pulumi.decodeString,
      ),
      functionAppResourceId: pulumi.decodeOptionalInput(
        map['functionAppResourceId'],
        pulumi.decodeString,
      ),
      isForced: pulumi.decodeOptionalInput(map['isForced'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
