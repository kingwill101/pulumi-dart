// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_study_spec_parameter_spec_categorical_value_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_study_spec_parameter_spec_conditional_parameter_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_study_spec_parameter_spec_discrete_value_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_study_spec_parameter_spec_double_value_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_study_spec_parameter_spec_integer_value_spec_response.dart';

/// Represents a single parameter to optimize.
class const GoogleCloudAiplatformV1beta1StudySpecParameterSpecResponse({
  /// The value spec for a 'CATEGORICAL' parameter.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1StudySpecParameterSpecCategoricalValueSpecResponse
  >
  categoricalValueSpec,

  /// A conditional parameter node is active if the parameter's value matches the conditional node's parent_value_condition. If two items in conditional_parameter_specs have the same name, they must have disjoint parent_value_condition.
  required final pulumi.Input<
    List<
      GoogleCloudAiplatformV1beta1StudySpecParameterSpecConditionalParameterSpecResponse
    >
  >
  conditionalParameterSpecs,

  /// The value spec for a 'DISCRETE' parameter.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1StudySpecParameterSpecDiscreteValueSpecResponse
  >
  discreteValueSpec,

  /// The value spec for a 'DOUBLE' parameter.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1StudySpecParameterSpecDoubleValueSpecResponse
  >
  doubleValueSpec,

  /// The value spec for an 'INTEGER' parameter.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1StudySpecParameterSpecIntegerValueSpecResponse
  >
  integerValueSpec,

  /// The ID of the parameter. Must not contain whitespaces and must be unique amongst all ParameterSpecs.
  required final pulumi.Input<String> parameterId,

  /// How the parameter should be scaled. Leave unset for `CATEGORICAL` parameters.
  required final pulumi.Input<String> scaleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalValueSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1StudySpecParameterSpecCategoricalValueSpecResponse,
            Map<String, dynamic>
          >(categoricalValueSpec, (value) => value.toMap()),
      'conditionalParameterSpecs':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudAiplatformV1beta1StudySpecParameterSpecConditionalParameterSpecResponse
            >,
            List<Map<String, dynamic>>
          >(
            conditionalParameterSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1StudySpecParameterSpecConditionalParameterSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discreteValueSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1StudySpecParameterSpecDiscreteValueSpecResponse,
            Map<String, dynamic>
          >(discreteValueSpec, (value) => value.toMap()),
      'doubleValueSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1StudySpecParameterSpecDoubleValueSpecResponse,
            Map<String, dynamic>
          >(doubleValueSpec, (value) => value.toMap()),
      'integerValueSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1StudySpecParameterSpecIntegerValueSpecResponse,
            Map<String, dynamic>
          >(integerValueSpec, (value) => value.toMap()),
      'parameterId': parameterId,
      'scaleType': scaleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalValueSpec: pulumi.decodeObjectInput(
        map['categoricalValueSpec'],
        GoogleCloudAiplatformV1beta1StudySpecParameterSpecCategoricalValueSpecResponse
            .fromMap,
      ),
      conditionalParameterSpecs: pulumi.decodeInput(
        map['conditionalParameterSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1StudySpecParameterSpecConditionalParameterSpecResponse
              .fromMap,
        ),
      ),
      discreteValueSpec: pulumi.decodeObjectInput(
        map['discreteValueSpec'],
        GoogleCloudAiplatformV1beta1StudySpecParameterSpecDiscreteValueSpecResponse
            .fromMap,
      ),
      doubleValueSpec: pulumi.decodeObjectInput(
        map['doubleValueSpec'],
        GoogleCloudAiplatformV1beta1StudySpecParameterSpecDoubleValueSpecResponse
            .fromMap,
      ),
      integerValueSpec: pulumi.decodeObjectInput(
        map['integerValueSpec'],
        GoogleCloudAiplatformV1beta1StudySpecParameterSpecIntegerValueSpecResponse
            .fromMap,
      ),
      parameterId: pulumi.decodeInput(map['parameterId'], pulumi.decodeString),
      scaleType: pulumi.decodeInput(map['scaleType'], pulumi.decodeString),
    );
  }
}
