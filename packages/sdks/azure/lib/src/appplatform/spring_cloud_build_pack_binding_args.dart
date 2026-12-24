// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_build_pack_binding_launch.dart';

/// {@template pulumi_appplatform_spring_cloud_build_pack_binding_spring_cloud_build_pack_binding_args_doc}
/// The set of arguments for SpringCloudBuildPackBinding.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_build_pack_binding_spring_cloud_build_pack_binding_args_doc}
class const SpringCloudBuildPackBindingArgs({
  /// Specifies the Build Pack Binding Type. Allowed values are `ApacheSkyWalking`, `AppDynamics`, `ApplicationInsights`, `Dynatrace`, `ElasticAPM` and `NewRelic`.
  final pulumi.Input<String?>? bindingType,

  /// A `launch` block as defined below.
  final pulumi.Input<SpringCloudBuildPackBindingLaunch?>? launch,

  /// The name which should be used for this Spring Cloud Build Pack Binding. Changing this forces a new Spring Cloud Build Pack Binding to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud Builder. Changing this forces a new Spring Cloud Build Pack Binding to be created.
  required final pulumi.Input<String> springCloudBuilderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingType': ?bindingType,
      'launch':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudBuildPackBindingLaunch,
            Map<String, dynamic>
          >(launch, (value) => value.toMap()),
      'name': ?name,
      'springCloudBuilderId': springCloudBuilderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingType: pulumi.decodeOptionalInput(
        map['bindingType'],
        pulumi.decodeString,
      ),
      launch: pulumi.decodeOptionalObjectInput(
        map['launch'],
        SpringCloudBuildPackBindingLaunch.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudBuilderId: pulumi.decodeInput(
        map['springCloudBuilderId'],
        pulumi.decodeString,
      ),
    );
  }
}
