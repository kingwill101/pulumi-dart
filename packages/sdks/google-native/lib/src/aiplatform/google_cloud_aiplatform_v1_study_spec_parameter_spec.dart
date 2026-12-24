// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_categorical_value_spec.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_conditional_parameter_spec.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_discrete_value_spec.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_double_value_spec.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_integer_value_spec.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_scale_type.dart';

/// Represents a single parameter to optimize.
class const GoogleCloudAiplatformV1StudySpecParameterSpec({
  /// The value spec for a 'CATEGORICAL' parameter.
  final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecParameterSpecCategoricalValueSpec?
  >?
  categoricalValueSpec,

  /// A conditional parameter node is active if the parameter's value matches the conditional node's parent_value_condition. If two items in conditional_parameter_specs have the same name, they must have disjoint parent_value_condition.
  final pulumi.Input<
    List<GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec>?
  >?
  conditionalParameterSpecs,

  /// The value spec for a 'DISCRETE' parameter.
  final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecParameterSpecDiscreteValueSpec?
  >?
  discreteValueSpec,

  /// The value spec for a 'DOUBLE' parameter.
  final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecParameterSpecDoubleValueSpec?
  >?
  doubleValueSpec,

  /// The value spec for an 'INTEGER' parameter.
  final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecParameterSpecIntegerValueSpec?
  >?
  integerValueSpec,

  /// The ID of the parameter. Must not contain whitespaces and must be unique amongst all ParameterSpecs.
  required final pulumi.Input<String> parameterId,

  /// How the parameter should be scaled. Leave unset for `CATEGORICAL` parameters.
  final pulumi.Input<GoogleCloudAiplatformV1StudySpecParameterSpecScaleType?>?
  scaleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalValueSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpecCategoricalValueSpec,
            Map<String, dynamic>
          >(categoricalValueSpec, (value) => value.toMap()),
      'conditionalParameterSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec
            >,
            List<Map<String, dynamic>>
          >(
            conditionalParameterSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discreteValueSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpecDiscreteValueSpec,
            Map<String, dynamic>
          >(discreteValueSpec, (value) => value.toMap()),
      'doubleValueSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpecDoubleValueSpec,
            Map<String, dynamic>
          >(doubleValueSpec, (value) => value.toMap()),
      'integerValueSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpecIntegerValueSpec,
            Map<String, dynamic>
          >(integerValueSpec, (value) => value.toMap()),
      'parameterId': parameterId,
      'scaleType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1StudySpecParameterSpecScaleType,
            String
          >(scaleType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalValueSpec: pulumi.decodeOptionalObjectInput(
        map['categoricalValueSpec'],
        GoogleCloudAiplatformV1StudySpecParameterSpecCategoricalValueSpec
            .fromMap,
      ),
      conditionalParameterSpecs: pulumi.decodeOptionalInput(
        map['conditionalParameterSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec
              .fromMap,
        ),
      ),
      discreteValueSpec: pulumi.decodeOptionalObjectInput(
        map['discreteValueSpec'],
        GoogleCloudAiplatformV1StudySpecParameterSpecDiscreteValueSpec.fromMap,
      ),
      doubleValueSpec: pulumi.decodeOptionalObjectInput(
        map['doubleValueSpec'],
        GoogleCloudAiplatformV1StudySpecParameterSpecDoubleValueSpec.fromMap,
      ),
      integerValueSpec: pulumi.decodeOptionalObjectInput(
        map['integerValueSpec'],
        GoogleCloudAiplatformV1StudySpecParameterSpecIntegerValueSpec.fromMap,
      ),
      parameterId: pulumi.decodeInput(map['parameterId'], pulumi.decodeString),
      scaleType: pulumi.decodeEnumOptionalInput(
        map['scaleType'],
        GoogleCloudAiplatformV1StudySpecParameterSpecScaleType.fromValue,
      ),
    );
  }
}
