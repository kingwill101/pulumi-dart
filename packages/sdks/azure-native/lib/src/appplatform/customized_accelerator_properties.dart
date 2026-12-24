// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_git_repository.dart';

/// Customized accelerator properties payload
class const CustomizedAcceleratorProperties({
  final pulumi.Input<List<String>?>? acceleratorTags,

  /// Type of the customized accelerator.
  final pulumi.Input<dynamic>? acceleratorType,
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? displayName,
  required final pulumi.Input<AcceleratorGitRepository> gitRepository,
  final pulumi.Input<String?>? iconUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorTags': ?acceleratorTags,
      'acceleratorType': ?acceleratorType,
      'description': ?description,
      'displayName': ?displayName,
      'gitRepository':
          pulumi.Input.mapInputValue<
            AcceleratorGitRepository,
            Map<String, dynamic>
          >(gitRepository, (value) => value.toMap()),
      'iconUrl': ?iconUrl,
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
        (value) => value,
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
        AcceleratorGitRepository.fromMap,
      ),
      iconUrl: pulumi.decodeOptionalInput(map['iconUrl'], pulumi.decodeString),
    );
  }
}
