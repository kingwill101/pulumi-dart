// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An output object, containing all information associated with the named output. All outputs are contained under a streaming job.
class const OutputType({
  /// Describes the data source that output will be written to. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// The size window to constrain a Stream Analytics output to.
  final pulumi.Input<int?>? sizeWindow,

  /// The time frame for filtering Stream Analytics job outputs.
  final pulumi.Input<String?>? timeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasource': ?datasource,
      'name': ?name,
      'serialization': ?serialization,
      'sizeWindow': ?sizeWindow,
      'timeWindow': ?timeWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serialization: pulumi.decodeOptionalInput(
        map['serialization'],
        (value) => value,
      ),
      sizeWindow: pulumi.decodeOptionalInput(
        map['sizeWindow'],
        pulumi.decodeInt,
      ),
      timeWindow: pulumi.decodeOptionalInput(
        map['timeWindow'],
        pulumi.decodeString,
      ),
    );
  }
}
