// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_off_peak_window_options_off_peak_window_window_start_time.dart';

class const DomainOffPeakWindowOptionsOffPeakWindow({
  /// Configuration block for the 10-hour window for updates. Detailed below.
  final pulumi.Input<DomainOffPeakWindowOptionsOffPeakWindowWindowStartTime?>?
  windowStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'windowStartTime':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOffPeakWindowOptionsOffPeakWindowWindowStartTime,
            Map<String, dynamic>
          >(windowStartTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      windowStartTime: pulumi.decodeOptionalObjectInput(
        map['windowStartTime'],
        DomainOffPeakWindowOptionsOffPeakWindowWindowStartTime.fromMap,
      ),
    );
  }
}
