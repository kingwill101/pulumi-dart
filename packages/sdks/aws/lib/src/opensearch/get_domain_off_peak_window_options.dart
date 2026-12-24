// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_off_peak_window_options_off_peak_window.dart';

class const GetDomainOffPeakWindowOptions({
  /// Enabled disabled toggle for off-peak update window
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<List<GetDomainOffPeakWindowOptionsOffPeakWindow>>
  offPeakWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'offPeakWindows':
          pulumi.Input.mapInputValue<
            List<GetDomainOffPeakWindowOptionsOffPeakWindow>,
            List<Map<String, dynamic>>
          >(
            offPeakWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainOffPeakWindowOptionsOffPeakWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      offPeakWindows: pulumi.decodeInput(
        map['offPeakWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainOffPeakWindowOptionsOffPeakWindow.fromMap,
        ),
      ),
    );
  }
}
