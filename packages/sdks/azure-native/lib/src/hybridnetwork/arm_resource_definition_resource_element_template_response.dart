// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsdartifact_profile_response.dart';

/// The arm template RE.
class const ArmResourceDefinitionResourceElementTemplateResponse({
  /// Artifact profile properties.
  final pulumi.Input<NSDArtifactProfileResponse?>? artifactProfile,

  /// Name and value pairs that define the parameter values. It can be  a well formed escaped JSON string.
  final pulumi.Input<String?>? parameterValues,

  /// The template type.
  final pulumi.Input<String?>? templateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NSDArtifactProfileResponse,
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
        NSDArtifactProfileResponse.fromMap,
      ),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        pulumi.decodeString,
      ),
      templateType: pulumi.decodeOptionalInput(
        map['templateType'],
        pulumi.decodeString,
      ),
    );
  }
}
