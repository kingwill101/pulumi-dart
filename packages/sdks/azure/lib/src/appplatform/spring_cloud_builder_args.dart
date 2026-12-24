// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_builder_build_pack_group.dart';
import 'spring_cloud_builder_stack.dart';

/// {@template pulumi_appplatform_spring_cloud_builder_spring_cloud_builder_args_doc}
/// The set of arguments for SpringCloudBuilder.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_builder_spring_cloud_builder_args_doc}
class const SpringCloudBuilderArgs({
  /// One or more `buildPackGroup` blocks as defined below.
  required final pulumi.Input<List<SpringCloudBuilderBuildPackGroup>>
  buildPackGroups,

  /// The name which should be used for this Spring Cloud Builder. Changing this forces a new Spring Cloud Builder to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud Service. Changing this forces a new Spring Cloud Builder to be created.
  required final pulumi.Input<String> springCloudServiceId,

  /// A `stack` block as defined below.
  required final pulumi.Input<SpringCloudBuilderStack> stack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildPackGroups':
          pulumi.Input.mapInputValue<
            List<SpringCloudBuilderBuildPackGroup>,
            List<Map<String, dynamic>>
          >(
            buildPackGroups,
            (value) =>
                pulumi.Input.encodeList<
                  SpringCloudBuilderBuildPackGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'springCloudServiceId': springCloudServiceId,
      'stack':
          pulumi.Input.mapInputValue<
            SpringCloudBuilderStack,
            Map<String, dynamic>
          >(stack, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildPackGroups: pulumi.decodeInput(
        map['buildPackGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringCloudBuilderBuildPackGroup.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudServiceId: pulumi.decodeInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
      stack: pulumi.decodeObjectInput(
        map['stack'],
        SpringCloudBuilderStack.fromMap,
      ),
    );
  }
}
