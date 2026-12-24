// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_accelerator_config_type.dart';

/// Represents a hardware accelerator request config. Note that the AcceleratorConfig can be used in both Jobs and Versions. Learn more about [accelerators for training](/ml-engine/docs/using-gpus) and [accelerators for online prediction](/ml-engine/docs/machine-types-online-prediction#gpus).
class const GoogleCloudMlV1AcceleratorConfig({
  /// The number of accelerators to attach to each machine running the job.
  final pulumi.Input<String?>? count,

  /// The type of accelerator to use.
  final pulumi.Input<GoogleCloudMlV1AcceleratorConfigType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1AcceleratorConfigType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudMlV1AcceleratorConfigType.fromValue,
      ),
    );
  }
}
