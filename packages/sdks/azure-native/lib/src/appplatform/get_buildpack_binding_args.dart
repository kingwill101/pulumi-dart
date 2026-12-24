// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_buildpack_binding_args_doc}
/// Arguments for getBuildpackBinding.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_buildpack_binding_args_doc}
class const GetBuildpackBindingArgs({
  /// The name of the build service resource.
  required final pulumi.Input<String> buildServiceName,

  /// The name of the builder resource.
  required final pulumi.Input<String> builderName,

  /// The name of the Buildpack Binding Name
  required final pulumi.Input<String> buildpackBindingName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildServiceName': buildServiceName,
      'builderName': builderName,
      'buildpackBindingName': buildpackBindingName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildServiceName: pulumi.decodeInput(
        map['buildServiceName'],
        pulumi.decodeString,
      ),
      builderName: pulumi.decodeInput(map['builderName'], pulumi.decodeString),
      buildpackBindingName: pulumi.decodeInput(
        map['buildpackBindingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
