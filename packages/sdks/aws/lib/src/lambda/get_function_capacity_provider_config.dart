// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_capacity_provider_config_lambda_managed_instances_capacity_provider_config.dart';

class const GetFunctionCapacityProviderConfig({
  /// Configuration block for Lambda Managed Instances Capacity Provider. See `lambdaManagedInstancesCapacityProviderConfig` below.
  required final pulumi.Input<
    List<
      GetFunctionCapacityProviderConfigLambdaManagedInstancesCapacityProviderConfig
    >
  >
  lambdaManagedInstancesCapacityProviderConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdaManagedInstancesCapacityProviderConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetFunctionCapacityProviderConfigLambdaManagedInstancesCapacityProviderConfig
            >,
            List<Map<String, dynamic>>
          >(
            lambdaManagedInstancesCapacityProviderConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionCapacityProviderConfigLambdaManagedInstancesCapacityProviderConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaManagedInstancesCapacityProviderConfigs: pulumi.decodeInput(
        map['lambdaManagedInstancesCapacityProviderConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionCapacityProviderConfigLambdaManagedInstancesCapacityProviderConfig
              .fromMap,
        ),
      ),
    );
  }
}
