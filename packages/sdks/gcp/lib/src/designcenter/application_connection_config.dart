// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_connection_config_destination_component_parameter.dart';
import 'application_connection_config_source_component_parameter.dart';

class const ApplicationConnectionConfig({
  /// The URI of the connection.
  required final pulumi.Input<String> connectionUri,

  /// The parameters of the connection associated with the destination
  /// component.
  /// Structure is documented below.
  final pulumi.Input<
    List<ApplicationConnectionConfigDestinationComponentParameter>?
  >?
  destinationComponentParameters,

  /// The parameters of the connection associated with the source
  /// component.
  /// Structure is documented below.
  final pulumi.Input<
    List<ApplicationConnectionConfigSourceComponentParameter>?
  >?
  sourceComponentParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionUri': connectionUri,
      'destinationComponentParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationConnectionConfigDestinationComponentParameter>,
            List<Map<String, dynamic>>
          >(
            destinationComponentParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationConnectionConfigDestinationComponentParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceComponentParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationConnectionConfigSourceComponentParameter>,
            List<Map<String, dynamic>>
          >(
            sourceComponentParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationConnectionConfigSourceComponentParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionUri: pulumi.decodeInput(
        map['connectionUri'],
        pulumi.decodeString,
      ),
      destinationComponentParameters: pulumi.decodeOptionalInput(
        map['destinationComponentParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationConnectionConfigDestinationComponentParameter.fromMap,
        ),
      ),
      sourceComponentParameters: pulumi.decodeOptionalInput(
        map['sourceComponentParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationConnectionConfigSourceComponentParameter.fromMap,
        ),
      ),
    );
  }
}
