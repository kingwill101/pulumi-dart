// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_filter_ref_parameter.dart';

class const DomainDevicesInterfaceFilterRef({
  /// Defines the specific filter to apply to the network interface.
  required final pulumi.Input<String> filter,

  /// Configures parameters for the referenced filter.
  final pulumi.Input<List<DomainDevicesInterfaceFilterRefParameter>?>?
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': filter,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesInterfaceFilterRefParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesInterfaceFilterRefParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesInterfaceFilterRefParameter.fromMap,
        ),
      ),
    );
  }
}
