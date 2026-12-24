// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'builder_properties.dart';

/// {@template pulumi_appplatform_build_service_builder_args_doc}
/// The set of arguments for BuildServiceBuilder.
/// {@endtemplate}
/// {@macro pulumi_appplatform_build_service_builder_args_doc}
class const BuildServiceBuilderArgs({
  /// The name of the build service resource.
  required final pulumi.Input<String> buildServiceName,

  /// The name of the builder resource.
  final pulumi.Input<String?>? builderName,

  /// Property of the Builder resource.
  final pulumi.Input<BuilderProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildServiceName': buildServiceName,
      'builderName': ?builderName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BuilderProperties,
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
      builderName: pulumi.decodeOptionalInput(
        map['builderName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BuilderProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
