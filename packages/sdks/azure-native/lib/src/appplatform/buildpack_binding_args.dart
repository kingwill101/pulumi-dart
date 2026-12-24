// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'buildpack_binding_properties.dart';

/// {@template pulumi_appplatform_buildpack_binding_args_doc}
/// The set of arguments for BuildpackBinding.
/// {@endtemplate}
/// {@macro pulumi_appplatform_buildpack_binding_args_doc}
class const BuildpackBindingArgs({
  /// The name of the build service resource.
  required final pulumi.Input<String> buildServiceName,

  /// The name of the builder resource.
  required final pulumi.Input<String> builderName,

  /// The name of the Buildpack Binding Name
  final pulumi.Input<String?>? buildpackBindingName,

  /// Properties of a buildpack binding
  final pulumi.Input<BuildpackBindingProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildServiceName': buildServiceName,
      'builderName': builderName,
      'buildpackBindingName': ?buildpackBindingName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BuildpackBindingProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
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
      buildpackBindingName: pulumi.decodeOptionalInput(
        map['buildpackBindingName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BuildpackBindingProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
