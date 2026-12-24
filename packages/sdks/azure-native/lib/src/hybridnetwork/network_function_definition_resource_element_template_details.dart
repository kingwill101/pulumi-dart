// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_resource_definition_resource_element_template.dart';
import 'depends_on_profile.dart';

/// The network function definition resource element template details.
class const NetworkFunctionDefinitionResourceElementTemplateDetails({
  /// The resource element template type.
  final pulumi.Input<ArmResourceDefinitionResourceElementTemplate?>?
  configuration,

  /// The depends on profile.
  final pulumi.Input<DependsOnProfile?>? dependsOnProfile,

  /// Name of the resource element template.
  final pulumi.Input<String?>? name,

  /// The resource element template type.
  /// Expected value is 'NetworkFunctionDefinition'.
  required final pulumi.Input<String> resourceElementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ArmResourceDefinitionResourceElementTemplate,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'dependsOnProfile':
          ?pulumi.Input.mapOptionalInputValue<
            DependsOnProfile,
            Map<String, dynamic>
          >(dependsOnProfile, (value) => value.toMap()),
      'name': ?name,
      'resourceElementType': resourceElementType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ArmResourceDefinitionResourceElementTemplate.fromMap,
      ),
      dependsOnProfile: pulumi.decodeOptionalObjectInput(
        map['dependsOnProfile'],
        DependsOnProfile.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceElementType: pulumi.decodeInput(
        map['resourceElementType'],
        pulumi.decodeString,
      ),
    );
  }
}
