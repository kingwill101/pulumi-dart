// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_off_peak_window_options_off_peak_window_window_start_time.dart';

class const GetDomainOffPeakWindowOptionsOffPeakWindow({
  /// 10h window for updates
  required final pulumi.Input<
    List<GetDomainOffPeakWindowOptionsOffPeakWindowWindowStartTime>
  >
  windowStartTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'windowStartTimes':
          pulumi.Input.mapInputValue<
            List<GetDomainOffPeakWindowOptionsOffPeakWindowWindowStartTime>,
            List<Map<String, dynamic>>
          >(
            windowStartTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainOffPeakWindowOptionsOffPeakWindowWindowStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      windowStartTimes: pulumi.decodeInput(
        map['windowStartTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainOffPeakWindowOptionsOffPeakWindowWindowStartTime.fromMap,
        ),
      ),
    );
  }
}
