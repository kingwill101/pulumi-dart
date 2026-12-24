// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Output
class const OutputResponse({
  /// Property description
  final pulumi.Input<String?>? description,

  /// Property exportName
  final pulumi.Input<String?>? exportName,

  /// Property outputKey
  final pulumi.Input<String?>? outputKey,

  /// Property outputValue
  final pulumi.Input<String?>? outputValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'exportName': ?exportName,
      'outputKey': ?outputKey,
      'outputValue': ?outputValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      exportName: pulumi.decodeOptionalInput(
        map['exportName'],
        pulumi.decodeString,
      ),
      outputKey: pulumi.decodeOptionalInput(
        map['outputKey'],
        pulumi.decodeString,
      ),
      outputValue: pulumi.decodeOptionalInput(
        map['outputValue'],
        pulumi.decodeString,
      ),
    );
  }
}
