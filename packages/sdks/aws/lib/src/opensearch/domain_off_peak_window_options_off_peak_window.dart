// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'domain_off_peak_window_options_off_peak_window_window_start_time.dart';

class DomainOffPeakWindowOptionsOffPeakWindow {
  /// Configuration block for the 10-hour window for updates. Detailed below.
  final pulumi.Input<DomainOffPeakWindowOptionsOffPeakWindowWindowStartTime?>? windowStartTime;

  /// Creates a new [DomainOffPeakWindowOptionsOffPeakWindow].
  /// [windowStartTime] Configuration block for the 10-hour window for updates. Detailed below.
  const DomainOffPeakWindowOptionsOffPeakWindow({
    this.windowStartTime,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'windowStartTime': ?pulumi.Input.mapOptionalInputValue<DomainOffPeakWindowOptionsOffPeakWindowWindowStartTime, Map<String, dynamic>>(windowStartTime, (value) => value.toMap()),
    };
  }

  factory DomainOffPeakWindowOptionsOffPeakWindow.fromMap(Map<String, dynamic> map) {
    return DomainOffPeakWindowOptionsOffPeakWindow(
      windowStartTime: (() { final guardedValue = map['windowStartTime']; if (guardedValue == null) return null; return pulumi.Input.fromValue(DomainOffPeakWindowOptionsOffPeakWindowWindowStartTime.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
