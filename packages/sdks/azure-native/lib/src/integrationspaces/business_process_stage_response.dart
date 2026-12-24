// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of business process stage.
class const BusinessProcessStageResponse({
  /// The description of the business stage.
  final pulumi.Input<String?>? description,

  /// The properties within the properties of the business process stage.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The property to keep track of stages before current in the business process stage.
  final pulumi.Input<List<String>?>? stagesBefore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'properties': ?properties,
      'stagesBefore': ?stagesBefore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      stagesBefore: pulumi.decodeOptionalInput(
        map['stagesBefore'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
