// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_exclusion_options_response.dart';

/// Represents an arbitrary window of time.
class const TimeWindowResponse({
  /// The time that the window ends. The end time should take place after the start time.
  required final pulumi.Input<String> endTime,

  /// MaintenanceExclusionOptions provides maintenance exclusion related options.
  required final pulumi.Input<MaintenanceExclusionOptionsResponse>
  maintenanceExclusionOptions,

  /// The time that the window first starts.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'maintenanceExclusionOptions':
          pulumi.Input.mapInputValue<
            MaintenanceExclusionOptionsResponse,
            Map<String, dynamic>
          >(maintenanceExclusionOptions, (value) => value.toMap()),
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      maintenanceExclusionOptions: pulumi.decodeObjectInput(
        map['maintenanceExclusionOptions'],
        MaintenanceExclusionOptionsResponse.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
