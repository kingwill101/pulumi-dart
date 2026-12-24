// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RegistryCacheRule resources.
class const RegistryCacheRuleState({
  /// The ID of the Container Registry where the Cache Rule should apply. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? containerRegistryId,

  /// The ARM resource ID of the Credential Store which is associated with the Cache Rule.
  final pulumi.Input<String?>? credentialSetId,

  /// Specifies the name of the Container Registry Cache Rule. Only Alphanumeric characters allowed. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the source repository path. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceRepo,

  /// The name of the new repository path to store artifacts. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetRepo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryId': ?containerRegistryId,
      'credentialSetId': ?credentialSetId,
      'name': ?name,
      'sourceRepo': ?sourceRepo,
      'targetRepo': ?targetRepo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryId: pulumi.decodeOptionalInput(
        map['containerRegistryId'],
        pulumi.decodeString,
      ),
      credentialSetId: pulumi.decodeOptionalInput(
        map['credentialSetId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceRepo: pulumi.decodeOptionalInput(
        map['sourceRepo'],
        pulumi.decodeString,
      ),
      targetRepo: pulumi.decodeOptionalInput(
        map['targetRepo'],
        pulumi.decodeString,
      ),
    );
  }
}
