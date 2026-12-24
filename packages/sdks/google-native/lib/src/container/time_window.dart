// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_exclusion_options.dart';

/// Represents an arbitrary window of time.
class const TimeWindow({
  /// The time that the window ends. The end time should take place after the start time.
  final pulumi.Input<String?>? endTime,

  /// MaintenanceExclusionOptions provides maintenance exclusion related options.
  final pulumi.Input<MaintenanceExclusionOptions?>? maintenanceExclusionOptions,

  /// The time that the window first starts.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'maintenanceExclusionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceExclusionOptions,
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
        MaintenanceExclusionOptions.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
