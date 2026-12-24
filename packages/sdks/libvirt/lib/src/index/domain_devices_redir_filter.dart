// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_redir_filter_usb.dart';

class const DomainDevicesRedirFilter({
  /// Sets the parameters for the USB device redirection filter.
  final pulumi.Input<List<DomainDevicesRedirFilterUsb>?>? usbs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'usbs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesRedirFilterUsb>,
            List<Map<String, dynamic>>
          >(
            usbs,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesRedirFilterUsb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usbs: pulumi.decodeOptionalInput(
        map['usbs'],
        (value) =>
            pulumi.decodeObjectList(value, DomainDevicesRedirFilterUsb.fromMap),
      ),
    );
  }
}
