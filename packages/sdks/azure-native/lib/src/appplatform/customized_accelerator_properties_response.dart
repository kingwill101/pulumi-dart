// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_git_repository_response.dart';

/// Customized accelerator properties payload
class const CustomizedAcceleratorPropertiesResponse({
  final pulumi.Input<List<String>?>? acceleratorTags,

  /// Type of the customized accelerator.
  final pulumi.Input<String?>? acceleratorType,
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? displayName,
  required final pulumi.Input<AcceleratorGitRepositoryResponse> gitRepository,
  final pulumi.Input<String?>? iconUrl,

  /// Imports references all imports that this accelerator/fragment depends upon.
  required final pulumi.Input<List<String>> imports,

  /// State of the customized accelerator.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorTags': ?acceleratorTags,
      'acceleratorType': ?acceleratorType,
      'description': ?description,
      'displayName': ?displayName,
      'gitRepository':
          pulumi.Input.mapInputValue<
            AcceleratorGitRepositoryResponse,
            Map<String, dynamic>
          >(gitRepository, (value) => value.toMap()),
      'iconUrl': ?iconUrl,
      'imports': imports,
      'provisioningState': provisioningState,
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
        AcceleratorGitRepositoryResponse.fromMap,
      ),
      iconUrl: pulumi.decodeOptionalInput(map['iconUrl'], pulumi.decodeString),
      imports: pulumi.decodeInput(
        map['imports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
