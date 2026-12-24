// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_static_site_linked_backend_for_build_args_doc}
/// Arguments for getStaticSiteLinkedBackendForBuild.
/// {@endtemplate}
/// {@macro pulumi_web_get_static_site_linked_backend_for_build_args_doc}
class const GetStaticSiteLinkedBackendForBuildArgs({
  /// The stage site identifier
  required final pulumi.Input<String> environmentName,

  /// Name of the linked backend that should be retrieved
  required final pulumi.Input<String> linkedBackendName,

  /// Name of the static site
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'linkedBackendName': linkedBackendName,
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
      linkedBackendName: pulumi.decodeInput(
        map['linkedBackendName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
