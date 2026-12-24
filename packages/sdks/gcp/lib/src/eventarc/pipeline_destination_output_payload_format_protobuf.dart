// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineDestinationOutputPayloadFormatProtobuf({
  /// The entire schema definition is stored in this field.
  final pulumi.Input<String?>? schemaDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schemaDefinition': ?schemaDefinition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaDefinition: pulumi.decodeOptionalInput(
        map['schemaDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
