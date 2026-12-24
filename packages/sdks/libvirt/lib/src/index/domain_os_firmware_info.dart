// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_firmware_info_feature.dart';

class const DomainOsFirmwareInfo({
  /// Lists the optional features supported by the firmware.
  final pulumi.Input<List<DomainOsFirmwareInfoFeature>?>? features,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainOsFirmwareInfoFeature>,
            List<Map<String, dynamic>>
          >(
            features,
            (value) =>
                pulumi.Input.encodeList<
                  DomainOsFirmwareInfoFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) =>
            pulumi.decodeObjectList(value, DomainOsFirmwareInfoFeature.fromMap),
      ),
    );
  }
}
