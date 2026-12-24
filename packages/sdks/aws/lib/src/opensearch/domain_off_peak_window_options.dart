// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_off_peak_window_options_off_peak_window.dart';

class const DomainOffPeakWindowOptions({
  /// Enabled disabled toggle for off-peak update window.
  final pulumi.Input<bool?>? enabled,

  /// Configuration block for the off-peak window. Detailed below.
  final pulumi.Input<DomainOffPeakWindowOptionsOffPeakWindow?>? offPeakWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'offPeakWindow':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOffPeakWindowOptionsOffPeakWindow,
            Map<String, dynamic>
          >(offPeakWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      offPeakWindow: pulumi.decodeOptionalObjectInput(
        map['offPeakWindow'],
        DomainOffPeakWindowOptionsOffPeakWindow.fromMap,
      ),
    );
  }
}
