// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LifecyclePolicy
class const LifecyclePolicyResponse({
  /// The JSON repository policy text to apply to the repository. The JSON repository policy text to apply to the repository.
  final pulumi.Input<String?>? lifecyclePolicyText,

  /// The AWS account ID associated with the registry that contains the repository. If you do not specify a registry, the default registry is assumed. The AWS account ID associated with the registry that contains the repository. If you do not specify a registry, the default registry is assumed.
  final pulumi.Input<String?>? registryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lifecyclePolicyText': ?lifecyclePolicyText,
      'registryId': ?registryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lifecyclePolicyText: pulumi.decodeOptionalInput(
        map['lifecyclePolicyText'],
        pulumi.decodeString,
      ),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
    );
  }
}
