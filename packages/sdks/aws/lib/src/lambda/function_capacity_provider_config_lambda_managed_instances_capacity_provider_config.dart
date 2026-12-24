// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionCapacityProviderConfigLambdaManagedInstancesCapacityProviderConfig({
  /// ARN of the Capacity Provider.
  required final pulumi.Input<String> capacityProviderArn,

  /// Memory GiB per vCPU for the execution environment.
  final pulumi.Input<double?>? executionEnvironmentMemoryGibPerVcpu,

  /// Maximum concurrency per execution environment.
  final pulumi.Input<int?>? perExecutionEnvironmentMaxConcurrency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProviderArn': capacityProviderArn,
      'executionEnvironmentMemoryGibPerVcpu':
          ?executionEnvironmentMemoryGibPerVcpu,
      'perExecutionEnvironmentMaxConcurrency':
          ?perExecutionEnvironmentMaxConcurrency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityProviderArn: pulumi.decodeInput(
        map['capacityProviderArn'],
        pulumi.decodeString,
      ),
      executionEnvironmentMemoryGibPerVcpu: pulumi.decodeOptionalInput(
        map['executionEnvironmentMemoryGibPerVcpu'],
        pulumi.decodeNumber,
      ),
      perExecutionEnvironmentMaxConcurrency: pulumi.decodeOptionalInput(
        map['perExecutionEnvironmentMaxConcurrency'],
        pulumi.decodeInt,
      ),
    );
  }
}
