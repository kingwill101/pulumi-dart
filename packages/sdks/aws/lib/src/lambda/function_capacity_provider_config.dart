// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_capacity_provider_config_lambda_managed_instances_capacity_provider_config.dart';

class const FunctionCapacityProviderConfig({
  /// Configuration block for Lambda Managed Instances Capacity Provider. See below.
  required final pulumi.Input<
    FunctionCapacityProviderConfigLambdaManagedInstancesCapacityProviderConfig
  >
  lambdaManagedInstancesCapacityProviderConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdaManagedInstancesCapacityProviderConfig':
          pulumi.Input.mapInputValue<
            FunctionCapacityProviderConfigLambdaManagedInstancesCapacityProviderConfig,
            Map<String, dynamic>
          >(
            lambdaManagedInstancesCapacityProviderConfig,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaManagedInstancesCapacityProviderConfig: pulumi.decodeObjectInput(
        map['lambdaManagedInstancesCapacityProviderConfig'],
        FunctionCapacityProviderConfigLambdaManagedInstancesCapacityProviderConfig
            .fromMap,
      ),
    );
  }
}
