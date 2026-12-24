// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_metadata_config_mode.dart';

/// WorkloadMetadataConfig defines the metadata configuration to expose to workloads on the node pool.
class const WorkloadMetadataConfig({
  /// Mode is the configuration for how to expose metadata to workloads running on the node pool.
  final pulumi.Input<WorkloadMetadataConfigMode?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadMetadataConfigMode,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        WorkloadMetadataConfigMode.fromValue,
      ),
    );
  }
}
