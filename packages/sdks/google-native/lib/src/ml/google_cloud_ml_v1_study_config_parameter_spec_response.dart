// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_study_config_parameter_spec_categorical_value_spec_response.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_discrete_value_spec_response.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_double_value_spec_response.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_integer_value_spec_response.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_matching_parent_categorical_value_spec_response.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_matching_parent_discrete_value_spec_response.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_matching_parent_int_value_spec_response.dart';

/// Represents a single parameter to optimize.
class const GoogleCloudMlV1StudyConfigParameterSpecResponse({
  /// The value spec for a 'CATEGORICAL' parameter.
  required final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecCategoricalValueSpecResponse
  >
  categoricalValueSpec,

  /// A child node is active if the parameter's value matches the child node's matching_parent_values. If two items in child_parameter_specs have the same name, they must have disjoint matching_parent_values.
  required final pulumi.Input<
    List<GoogleCloudMlV1StudyConfigParameterSpecResponse>
  >
  childParameterSpecs,

  /// The value spec for a 'DISCRETE' parameter.
  required final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecDiscreteValueSpecResponse
  >
  discreteValueSpec,

  /// The value spec for a 'DOUBLE' parameter.
  required final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecDoubleValueSpecResponse
  >
  doubleValueSpec,

  /// The value spec for an 'INTEGER' parameter.
  required final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecIntegerValueSpecResponse
  >
  integerValueSpec,

  /// The parameter name must be unique amongst all ParameterSpecs.
  required final pulumi.Input<String> parameter,
  required final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecMatchingParentCategoricalValueSpecResponse
  >
  parentCategoricalValues,
  required final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecMatchingParentDiscreteValueSpecResponse
  >
  parentDiscreteValues,
  required final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecMatchingParentIntValueSpecResponse
  >
  parentIntValues,

  /// How the parameter should be scaled. Leave unset for categorical parameters.
  required final pulumi.Input<String> scaleType,

  /// The type of the parameter.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalValueSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecCategoricalValueSpecResponse,
            Map<String, dynamic>
          >(categoricalValueSpec, (value) => value.toMap()),
      'childParameterSpecs':
          pulumi.Input.mapInputValue<
            List<GoogleCloudMlV1StudyConfigParameterSpecResponse>,
            List<Map<String, dynamic>>
          >(
            childParameterSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1StudyConfigParameterSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discreteValueSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecDiscreteValueSpecResponse,
            Map<String, dynamic>
          >(discreteValueSpec, (value) => value.toMap()),
      'doubleValueSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecDoubleValueSpecResponse,
            Map<String, dynamic>
          >(doubleValueSpec, (value) => value.toMap()),
      'integerValueSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecIntegerValueSpecResponse,
            Map<String, dynamic>
          >(integerValueSpec, (value) => value.toMap()),
      'parameter': parameter,
      'parentCategoricalValues':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecMatchingParentCategoricalValueSpecResponse,
            Map<String, dynamic>
          >(parentCategoricalValues, (value) => value.toMap()),
      'parentDiscreteValues':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecMatchingParentDiscreteValueSpecResponse,
            Map<String, dynamic>
          >(parentDiscreteValues, (value) => value.toMap()),
      'parentIntValues':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecMatchingParentIntValueSpecResponse,
            Map<String, dynamic>
          >(parentIntValues, (value) => value.toMap()),
      'scaleType': scaleType,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalValueSpec: pulumi.decodeObjectInput(
        map['categoricalValueSpec'],
        GoogleCloudMlV1StudyConfigParameterSpecCategoricalValueSpecResponse
            .fromMap,
      ),
      childParameterSpecs: pulumi.decodeInput(
        map['childParameterSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1StudyConfigParameterSpecResponse.fromMap,
        ),
      ),
      discreteValueSpec: pulumi.decodeObjectInput(
        map['discreteValueSpec'],
        GoogleCloudMlV1StudyConfigParameterSpecDiscreteValueSpecResponse
            .fromMap,
      ),
      doubleValueSpec: pulumi.decodeObjectInput(
        map['doubleValueSpec'],
        GoogleCloudMlV1StudyConfigParameterSpecDoubleValueSpecResponse.fromMap,
      ),
      integerValueSpec: pulumi.decodeObjectInput(
        map['integerValueSpec'],
        GoogleCloudMlV1StudyConfigParameterSpecIntegerValueSpecResponse.fromMap,
      ),
      parameter: pulumi.decodeInput(map['parameter'], pulumi.decodeString),
      parentCategoricalValues: pulumi.decodeObjectInput(
        map['parentCategoricalValues'],
        GoogleCloudMlV1StudyConfigParameterSpecMatchingParentCategoricalValueSpecResponse
            .fromMap,
      ),
      parentDiscreteValues: pulumi.decodeObjectInput(
        map['parentDiscreteValues'],
        GoogleCloudMlV1StudyConfigParameterSpecMatchingParentDiscreteValueSpecResponse
            .fromMap,
      ),
      parentIntValues: pulumi.decodeObjectInput(
        map['parentIntValues'],
        GoogleCloudMlV1StudyConfigParameterSpecMatchingParentIntValueSpecResponse
            .fromMap,
      ),
      scaleType: pulumi.decodeInput(map['scaleType'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
