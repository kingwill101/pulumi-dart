// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_study_spec_parameter_spec.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_conditional_parameter_spec_categorical_value_condition.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_conditional_parameter_spec_discrete_value_condition.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_conditional_parameter_spec_int_value_condition.dart';

/// Represents a parameter spec with condition from its parent parameter.
class const GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec({
  /// The spec for a conditional parameter.
  required final pulumi.Input<GoogleCloudAiplatformV1StudySpecParameterSpec>
  parameterSpec,

  /// The spec for matching values from a parent parameter of `CATEGORICAL` type.
  final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecCategoricalValueCondition?
  >?
  parentCategoricalValues,

  /// The spec for matching values from a parent parameter of `DISCRETE` type.
  final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecDiscreteValueCondition?
  >?
  parentDiscreteValues,

  /// The spec for matching values from a parent parameter of `INTEGER` type.
  final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecIntValueCondition?
  >?
  parentIntValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpec,
            Map<String, dynamic>
          >(parameterSpec, (value) => value.toMap()),
      'parentCategoricalValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecCategoricalValueCondition,
            Map<String, dynamic>
          >(parentCategoricalValues, (value) => value.toMap()),
      'parentDiscreteValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecDiscreteValueCondition,
            Map<String, dynamic>
          >(parentDiscreteValues, (value) => value.toMap()),
      'parentIntValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecIntValueCondition,
            Map<String, dynamic>
          >(parentIntValues, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterSpec: pulumi.decodeObjectInput(
        map['parameterSpec'],
        GoogleCloudAiplatformV1StudySpecParameterSpec.fromMap,
      ),
      parentCategoricalValues: pulumi.decodeOptionalObjectInput(
        map['parentCategoricalValues'],
        GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecCategoricalValueCondition
            .fromMap,
      ),
      parentDiscreteValues: pulumi.decodeOptionalObjectInput(
        map['parentDiscreteValues'],
        GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecDiscreteValueCondition
            .fromMap,
      ),
      parentIntValues: pulumi.decodeOptionalObjectInput(
        map['parentIntValues'],
        GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecIntValueCondition
            .fromMap,
      ),
    );
  }
}
