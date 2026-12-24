// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address.dart';
import 'port_range.dart';
import 'tcpflag_field.dart';

/// Definition of MatchAttributes
class const MatchAttributes({
  /// Property destinationPorts
  final pulumi.Input<List<PortRange>?>? destinationPorts,

  /// Property destinations
  final pulumi.Input<List<Address>?>? destinations,

  /// Property protocols
  final pulumi.Input<List<int>?>? protocols,

  /// Property sourcePorts
  final pulumi.Input<List<PortRange>?>? sourcePorts,

  /// Property sources
  final pulumi.Input<List<Address>?>? sources,

  /// Property tcpFlags
  final pulumi.Input<List<TCPFlagField>?>? tcpFlags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<PortRange>,
            List<Map<String, dynamic>>
          >(
            destinationPorts,
            (value) => pulumi.Input.encodeList<PortRange, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<Address>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) => pulumi.Input.encodeList<Address, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'protocols': ?protocols,
      'sourcePorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<PortRange>,
            List<Map<String, dynamic>>
          >(
            sourcePorts,
            (value) => pulumi.Input.encodeList<PortRange, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<Address>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) => pulumi.Input.encodeList<Address, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'tcpFlags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TCPFlagField>,
            List<Map<String, dynamic>>
          >(
            tcpFlags,
            (value) =>
                pulumi.Input.encodeList<TCPFlagField, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeObjectList(value, PortRange.fromMap),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(value, Address.fromMap),
      ),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      sourcePorts: pulumi.decodeOptionalInput(
        map['sourcePorts'],
        (value) => pulumi.decodeObjectList(value, PortRange.fromMap),
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, Address.fromMap),
      ),
      tcpFlags: pulumi.decodeOptionalInput(
        map['tcpFlags'],
        (value) => pulumi.decodeObjectList(value, TCPFlagField.fromMap),
      ),
    );
  }
}
