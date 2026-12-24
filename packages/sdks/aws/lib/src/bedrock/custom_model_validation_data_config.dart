// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_model_validation_data_config_validator.dart';

class const CustomModelValidationDataConfig({
  /// Information about the validators. See `validator` below.
  required final pulumi.Input<List<CustomModelValidationDataConfigValidator>>
  validators,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validators':
          pulumi.Input.mapInputValue<
            List<CustomModelValidationDataConfigValidator>,
            List<Map<String, dynamic>>
          >(
            validators,
            (value) =>
                pulumi.Input.encodeList<
                  CustomModelValidationDataConfigValidator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validators: pulumi.decodeInput(
        map['validators'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomModelValidationDataConfigValidator.fromMap,
        ),
      ),
    );
  }
}
