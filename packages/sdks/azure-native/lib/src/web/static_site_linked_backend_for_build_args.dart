// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_static_site_linked_backend_for_build_args_doc}
/// The set of arguments for StaticSiteLinkedBackendForBuild.
/// {@endtemplate}
/// {@macro pulumi_web_static_site_linked_backend_for_build_args_doc}
class const StaticSiteLinkedBackendForBuildArgs({
  /// The resource id of the backend linked to the static site
  final pulumi.Input<String?>? backendResourceId,

  /// The stage site identifier
  required final pulumi.Input<String> environmentName,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the linked backend that should be retrieved
  final pulumi.Input<String?>? linkedBackendName,

  /// Name of the static site
  required final pulumi.Input<String> name,

  /// The region of the backend linked to the static site
  final pulumi.Input<String?>? region,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendResourceId': ?backendResourceId,
      'environmentName': environmentName,
      'kind': ?kind,
      'linkedBackendName': ?linkedBackendName,
      'name': name,
      'region': ?region,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendResourceId: pulumi.decodeOptionalInput(
        map['backendResourceId'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      linkedBackendName: pulumi.decodeOptionalInput(
        map['linkedBackendName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
