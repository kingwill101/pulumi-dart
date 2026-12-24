// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_warm_start_config_parent_hyper_parameter_tuning_job.dart';

class const HyperParameterTuningJobWarmStartConfig({
  /// Parent tuning jobs for warm start.
  final pulumi.Input<
    List<HyperParameterTuningJobWarmStartConfigParentHyperParameterTuningJob>?
  >?
  parentHyperParameterTuningJobs,

  /// Warm start mode.
  final pulumi.Input<String?>? warmStartType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentHyperParameterTuningJobs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              HyperParameterTuningJobWarmStartConfigParentHyperParameterTuningJob
            >,
            List<Map<String, dynamic>>
          >(
            parentHyperParameterTuningJobs,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobWarmStartConfigParentHyperParameterTuningJob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'warmStartType': ?warmStartType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentHyperParameterTuningJobs: pulumi.decodeOptionalInput(
        map['parentHyperParameterTuningJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobWarmStartConfigParentHyperParameterTuningJob
              .fromMap,
        ),
      ),
      warmStartType: pulumi.decodeOptionalInput(
        map['warmStartType'],
        pulumi.decodeString,
      ),
    );
  }
}
