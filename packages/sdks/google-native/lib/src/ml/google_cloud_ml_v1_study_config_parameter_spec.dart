// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_study_config_parameter_spec_categorical_value_spec.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_discrete_value_spec.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_double_value_spec.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_integer_value_spec.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_matching_parent_categorical_value_spec.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_matching_parent_discrete_value_spec.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_matching_parent_int_value_spec.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_scale_type.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_type.dart';

/// Represents a single parameter to optimize.
class const GoogleCloudMlV1StudyConfigParameterSpec({
  /// The value spec for a 'CATEGORICAL' parameter.
  final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecCategoricalValueSpec?
  >?
  categoricalValueSpec,

  /// A child node is active if the parameter's value matches the child node's matching_parent_values. If two items in child_parameter_specs have the same name, they must have disjoint matching_parent_values.
  final pulumi.Input<List<GoogleCloudMlV1StudyConfigParameterSpec>?>?
  childParameterSpecs,

  /// The value spec for a 'DISCRETE' parameter.
  final pulumi.Input<GoogleCloudMlV1StudyConfigParameterSpecDiscreteValueSpec?>?
  discreteValueSpec,

  /// The value spec for a 'DOUBLE' parameter.
  final pulumi.Input<GoogleCloudMlV1StudyConfigParameterSpecDoubleValueSpec?>?
  doubleValueSpec,

  /// The value spec for an 'INTEGER' parameter.
  final pulumi.Input<GoogleCloudMlV1StudyConfigParameterSpecIntegerValueSpec?>?
  integerValueSpec,

  /// The parameter name must be unique amongst all ParameterSpecs.
  required final pulumi.Input<String> parameter,
  final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecMatchingParentCategoricalValueSpec?
  >?
  parentCategoricalValues,
  final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecMatchingParentDiscreteValueSpec?
  >?
  parentDiscreteValues,
  final pulumi.Input<
    GoogleCloudMlV1StudyConfigParameterSpecMatchingParentIntValueSpec?
  >?
  parentIntValues,

  /// How the parameter should be scaled. Leave unset for categorical parameters.
  final pulumi.Input<GoogleCloudMlV1StudyConfigParameterSpecScaleType?>?
  scaleType,

  /// The type of the parameter.
  required final pulumi.Input<GoogleCloudMlV1StudyConfigParameterSpecType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalValueSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecCategoricalValueSpec,
            Map<String, dynamic>
          >(categoricalValueSpec, (value) => value.toMap()),
      'childParameterSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudMlV1StudyConfigParameterSpec>,
            List<Map<String, dynamic>>
          >(
            childParameterSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1StudyConfigParameterSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discreteValueSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecDiscreteValueSpec,
            Map<String, dynamic>
          >(discreteValueSpec, (value) => value.toMap()),
      'doubleValueSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecDoubleValueSpec,
            Map<String, dynamic>
          >(doubleValueSpec, (value) => value.toMap()),
      'integerValueSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecIntegerValueSpec,
            Map<String, dynamic>
          >(integerValueSpec, (value) => value.toMap()),
      'parameter': parameter,
      'parentCategoricalValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecMatchingParentCategoricalValueSpec,
            Map<String, dynamic>
          >(parentCategoricalValues, (value) => value.toMap()),
      'parentDiscreteValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecMatchingParentDiscreteValueSpec,
            Map<String, dynamic>
          >(parentDiscreteValues, (value) => value.toMap()),
      'parentIntValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecMatchingParentIntValueSpec,
            Map<String, dynamic>
          >(parentIntValues, (value) => value.toMap()),
      'scaleType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecScaleType,
            String
          >(scaleType, (value) => value.wireValue),
      'type':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigParameterSpecType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalValueSpec: pulumi.decodeOptionalObjectInput(
        map['categoricalValueSpec'],
        GoogleCloudMlV1StudyConfigParameterSpecCategoricalValueSpec.fromMap,
      ),
      childParameterSpecs: pulumi.decodeOptionalInput(
        map['childParameterSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1StudyConfigParameterSpec.fromMap,
        ),
      ),
      discreteValueSpec: pulumi.decodeOptionalObjectInput(
        map['discreteValueSpec'],
        GoogleCloudMlV1StudyConfigParameterSpecDiscreteValueSpec.fromMap,
      ),
      doubleValueSpec: pulumi.decodeOptionalObjectInput(
        map['doubleValueSpec'],
        GoogleCloudMlV1StudyConfigParameterSpecDoubleValueSpec.fromMap,
      ),
      integerValueSpec: pulumi.decodeOptionalObjectInput(
        map['integerValueSpec'],
        GoogleCloudMlV1StudyConfigParameterSpecIntegerValueSpec.fromMap,
      ),
      parameter: pulumi.decodeInput(map['parameter'], pulumi.decodeString),
      parentCategoricalValues: pulumi.decodeOptionalObjectInput(
        map['parentCategoricalValues'],
        GoogleCloudMlV1StudyConfigParameterSpecMatchingParentCategoricalValueSpec
            .fromMap,
      ),
      parentDiscreteValues: pulumi.decodeOptionalObjectInput(
        map['parentDiscreteValues'],
        GoogleCloudMlV1StudyConfigParameterSpecMatchingParentDiscreteValueSpec
            .fromMap,
      ),
      parentIntValues: pulumi.decodeOptionalObjectInput(
        map['parentIntValues'],
        GoogleCloudMlV1StudyConfigParameterSpecMatchingParentIntValueSpec
            .fromMap,
      ),
      scaleType: pulumi.decodeEnumOptionalInput(
        map['scaleType'],
        GoogleCloudMlV1StudyConfigParameterSpecScaleType.fromValue,
      ),
      type: pulumi.decodeEnumInput(
        map['type'],
        GoogleCloudMlV1StudyConfigParameterSpecType.fromValue,
      ),
    );
  }
}
