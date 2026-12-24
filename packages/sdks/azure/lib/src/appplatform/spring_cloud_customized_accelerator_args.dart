// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_customized_accelerator_git_repository.dart';

/// {@template pulumi_appplatform_spring_cloud_customized_accelerator_spring_cloud_customized_accelerator_args_doc}
/// The set of arguments for SpringCloudCustomizedAccelerator.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_customized_accelerator_spring_cloud_customized_accelerator_args_doc}
class const SpringCloudCustomizedAcceleratorArgs({
  /// Specifies a list of accelerator tags.
  final pulumi.Input<List<String>?>? acceleratorTags,

  /// Specifies the type of the Spring Cloud Customized Accelerator. Possible values are `Accelerator` and `Fragment`. Defaults to `Accelerator`.
  final pulumi.Input<String?>? acceleratorType,

  /// Specifies the description of the Spring Cloud Customized Accelerator.
  final pulumi.Input<String?>? description,

  /// Specifies the display name of the Spring Cloud Customized Accelerator..
  final pulumi.Input<String?>? displayName,

  /// A `gitRepository` block as defined below.
  required final pulumi.Input<SpringCloudCustomizedAcceleratorGitRepository>
  gitRepository,

  /// Specifies the icon URL of the Spring Cloud Customized Accelerator..
  final pulumi.Input<String?>? iconUrl,

  /// The name which should be used for this Spring Cloud Customized Accelerator. Changing this forces a new Spring Cloud Customized Accelerator to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud Accelerator. Changing this forces a new Spring Cloud Customized Accelerator to be created.
  required final pulumi.Input<String> springCloudAcceleratorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorTags': ?acceleratorTags,
      'acceleratorType': ?acceleratorType,
      'description': ?description,
      'displayName': ?displayName,
      'gitRepository':
          pulumi.Input.mapInputValue<
            SpringCloudCustomizedAcceleratorGitRepository,
            Map<String, dynamic>
          >(gitRepository, (value) => value.toMap()),
      'iconUrl': ?iconUrl,
      'name': ?name,
      'springCloudAcceleratorId': springCloudAcceleratorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorTags: pulumi.decodeOptionalInput(
        map['acceleratorTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gitRepository: pulumi.decodeObjectInput(
        map['gitRepository'],
        SpringCloudCustomizedAcceleratorGitRepository.fromMap,
      ),
      iconUrl: pulumi.decodeOptionalInput(map['iconUrl'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudAcceleratorId: pulumi.decodeInput(
        map['springCloudAcceleratorId'],
        pulumi.decodeString,
      ),
    );
  }
}
