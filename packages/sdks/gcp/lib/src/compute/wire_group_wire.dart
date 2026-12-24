// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wire_group_wire_endpoint.dart';
import 'wire_group_wire_wire_property.dart';

class const WireGroupWire({
  /// Indicates whether the wire group is administratively enabled.
  final pulumi.Input<bool?>? adminEnabled,

  /// Endpoints grouped by location, each mapping to interconnect configurations.
  /// Structure is documented below.
  final pulumi.Input<List<WireGroupWireEndpoint>?>? endpoints,

  /// (Output)
  final pulumi.Input<String?>? label,

  /// Default properties for wires within the group.
  /// Structure is documented below.
  final pulumi.Input<List<WireGroupWireWireProperty>?>? wireProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminEnabled': ?adminEnabled,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<WireGroupWireEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  WireGroupWireEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'label': ?label,
      'wireProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<WireGroupWireWireProperty>,
            List<Map<String, dynamic>>
          >(
            wireProperties,
            (value) =>
                pulumi.Input.encodeList<
                  WireGroupWireWireProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminEnabled: pulumi.decodeOptionalInput(
        map['adminEnabled'],
        pulumi.decodeBool,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, WireGroupWireEndpoint.fromMap),
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      wireProperties: pulumi.decodeOptionalInput(
        map['wireProperties'],
        (value) =>
            pulumi.decodeObjectList(value, WireGroupWireWireProperty.fromMap),
      ),
    );
  }
}
