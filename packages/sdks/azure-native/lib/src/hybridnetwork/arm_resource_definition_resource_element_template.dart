// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsdartifact_profile.dart';

/// The arm template RE.
class const ArmResourceDefinitionResourceElementTemplate({
  /// Artifact profile properties.
  final pulumi.Input<NSDArtifactProfile?>? artifactProfile,

  /// Name and value pairs that define the parameter values. It can be  a well formed escaped JSON string.
  final pulumi.Input<String?>? parameterValues,

  /// The template type.
  final pulumi.Input<dynamic>? templateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NSDArtifactProfile,
            Map<String, dynamic>
          >(artifactProfile, (value) => value.toMap()),
      'parameterValues': ?parameterValues,
      'templateType': ?templateType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactProfile: pulumi.decodeOptionalObjectInput(
        map['artifactProfile'],
        NSDArtifactProfile.fromMap,
      ),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        pulumi.decodeString,
      ),
      templateType: pulumi.decodeOptionalInput(
        map['templateType'],
        (value) => value,
      ),
    );
  }
}
