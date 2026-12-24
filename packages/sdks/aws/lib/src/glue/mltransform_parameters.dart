// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mltransform_parameters_find_matches_parameters.dart';

class const MLTransformParameters({
  /// Parameters for the find matches algorithm. See `findMatchesParameters`.
  required final pulumi.Input<MLTransformParametersFindMatchesParameters>
  findMatchesParameters,

  /// Type of machine learning transform. For information about the types of machine learning transforms, see [Creating Machine Learning Transforms](http://docs.aws.amazon.com/glue/latest/dg/add-job-machine-learning-transform.html).
  required final pulumi.Input<String> transformType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'findMatchesParameters':
          pulumi.Input.mapInputValue<
            MLTransformParametersFindMatchesParameters,
            Map<String, dynamic>
          >(findMatchesParameters, (value) => value.toMap()),
      'transformType': transformType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      findMatchesParameters: pulumi.decodeObjectInput(
        map['findMatchesParameters'],
        MLTransformParametersFindMatchesParameters.fromMap,
      ),
      transformType: pulumi.decodeInput(
        map['transformType'],
        pulumi.decodeString,
      ),
    );
  }
}
