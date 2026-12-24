// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_inputs_processing_configuration_lambda.dart';

class const AnalyticsApplicationInputsProcessingConfiguration({
  required final pulumi.Input<
    AnalyticsApplicationInputsProcessingConfigurationLambda
  >
  lambda,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambda':
          pulumi.Input.mapInputValue<
            AnalyticsApplicationInputsProcessingConfigurationLambda,
            Map<String, dynamic>
          >(lambda, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambda: pulumi.decodeObjectInput(
        map['lambda'],
        AnalyticsApplicationInputsProcessingConfigurationLambda.fromMap,
      ),
    );
  }
}
