// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_runtime_config_autotuning_config.dart';

class const BatchRuntimeConfig({
  /// Optional. Autotuning configuration of the workload.
  /// Structure is documented below.
  final pulumi.Input<BatchRuntimeConfigAutotuningConfig?>? autotuningConfig,

  /// Optional. Cohort identifier. Identifies families of the workloads having the same shape, e.g. daily ETL jobs.
  final pulumi.Input<String?>? cohort,

  /// Optional custom container image for the job runtime environment. If not specified, a default container image will be used.
  final pulumi.Input<String?>? containerImage,

  /// (Output)
  /// A mapping of property names to values, which are used to configure workload execution.
  final pulumi.Input<Map<String, String>?>? effectiveProperties,

  /// A mapping of property names to values, which are used to configure workload execution.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Version of the batch runtime.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autotuningConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BatchRuntimeConfigAutotuningConfig,
            Map<String, dynamic>
          >(autotuningConfig, (value) => value.toMap()),
      'cohort': ?cohort,
      'containerImage': ?containerImage,
      'effectiveProperties': ?effectiveProperties,
      'properties': ?properties,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autotuningConfig: pulumi.decodeOptionalObjectInput(
        map['autotuningConfig'],
        BatchRuntimeConfigAutotuningConfig.fromMap,
      ),
      cohort: pulumi.decodeOptionalInput(map['cohort'], pulumi.decodeString),
      containerImage: pulumi.decodeOptionalInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      effectiveProperties: pulumi.decodeOptionalInput(
        map['effectiveProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
