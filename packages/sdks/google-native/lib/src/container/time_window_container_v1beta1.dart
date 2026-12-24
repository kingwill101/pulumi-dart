// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_exclusion_options_container_v1beta1.dart';

/// Represents an arbitrary window of time.
class const TimeWindowContainerV1beta1({
  /// The time that the window ends. The end time should take place after the start time.
  final pulumi.Input<String?>? endTime,

  /// MaintenanceExclusionOptions provides maintenance exclusion related options.
  final pulumi.Input<MaintenanceExclusionOptionsContainerV1beta1?>?
  maintenanceExclusionOptions,

  /// The time that the window first starts.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'maintenanceExclusionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceExclusionOptionsContainerV1beta1,
            Map<String, dynamic>
          >(maintenanceExclusionOptions, (value) => value.toMap()),
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      maintenanceExclusionOptions: pulumi.decodeOptionalObjectInput(
        map['maintenanceExclusionOptions'],
        MaintenanceExclusionOptionsContainerV1beta1.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
