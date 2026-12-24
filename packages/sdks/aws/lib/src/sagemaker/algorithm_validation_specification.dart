// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles.dart';

class const AlgorithmValidationSpecification({
  /// Validation profiles for the algorithm. See Validation Profiles.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfiles
  >
  validationProfiles,

  /// IAM role ARN used for validation.
  required final pulumi.Input<String> validationRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validationProfiles':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfiles,
            Map<String, dynamic>
          >(validationProfiles, (value) => value.toMap()),
      'validationRole': validationRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validationProfiles: pulumi.decodeObjectInput(
        map['validationProfiles'],
        AlgorithmValidationSpecificationValidationProfiles.fromMap,
      ),
      validationRole: pulumi.decodeInput(
        map['validationRole'],
        pulumi.decodeString,
      ),
    );
  }
}
