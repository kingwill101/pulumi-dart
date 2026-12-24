// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of which streams are sent to which destinations.
class const DataFlowResponse({
  /// The builtIn transform to transform stream data
  final pulumi.Input<String?>? builtInTransform,

  /// List of destinations for this data flow.
  final pulumi.Input<List<String>?>? destinations,

  /// The output stream of the transform. Only required if the transform changes data to a different stream.
  final pulumi.Input<String?>? outputStream,

  /// List of streams for this data flow.
  final pulumi.Input<List<String>?>? streams,

  /// The KQL query to transform stream data.
  final pulumi.Input<String?>? transformKql,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtInTransform': ?builtInTransform,
      'destinations': ?destinations,
      'outputStream': ?outputStream,
      'streams': ?streams,
      'transformKql': ?transformKql,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtInTransform: pulumi.decodeOptionalInput(
        map['builtInTransform'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputStream: pulumi.decodeOptionalInput(
        map['outputStream'],
        pulumi.decodeString,
      ),
      streams: pulumi.decodeOptionalInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transformKql: pulumi.decodeOptionalInput(
        map['transformKql'],
        pulumi.decodeString,
      ),
    );
  }
}
