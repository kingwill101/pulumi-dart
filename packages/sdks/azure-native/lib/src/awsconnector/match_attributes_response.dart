// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_response.dart';
import 'port_range_response.dart';
import 'tcpflag_field_response.dart';

/// Definition of MatchAttributes
class const MatchAttributesResponse({
  /// Property destinationPorts
  final pulumi.Input<List<PortRangeResponse>?>? destinationPorts,

  /// Property destinations
  final pulumi.Input<List<AddressResponse>?>? destinations,

  /// Property protocols
  final pulumi.Input<List<int>?>? protocols,

  /// Property sourcePorts
  final pulumi.Input<List<PortRangeResponse>?>? sourcePorts,

  /// Property sources
  final pulumi.Input<List<AddressResponse>?>? sources,

  /// Property tcpFlags
  final pulumi.Input<List<TCPFlagFieldResponse>?>? tcpFlags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<PortRangeResponse>,
            List<Map<String, dynamic>>
          >(
            destinationPorts,
            (value) =>
                pulumi.Input.encodeList<
                  PortRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AddressResponse>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<AddressResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'protocols': ?protocols,
      'sourcePorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<PortRangeResponse>,
            List<Map<String, dynamic>>
          >(
            sourcePorts,
            (value) =>
                pulumi.Input.encodeList<
                  PortRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AddressResponse>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<AddressResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tcpFlags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TCPFlagFieldResponse>,
            List<Map<String, dynamic>>
          >(
            tcpFlags,
            (value) =>
                pulumi.Input.encodeList<
                  TCPFlagFieldResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeObjectList(value, PortRangeResponse.fromMap),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(value, AddressResponse.fromMap),
      ),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      sourcePorts: pulumi.decodeOptionalInput(
        map['sourcePorts'],
        (value) => pulumi.decodeObjectList(value, PortRangeResponse.fromMap),
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, AddressResponse.fromMap),
      ),
      tcpFlags: pulumi.decodeOptionalInput(
        map['tcpFlags'],
        (value) => pulumi.decodeObjectList(value, TCPFlagFieldResponse.fromMap),
      ),
    );
  }
}
