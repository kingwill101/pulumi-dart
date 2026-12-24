// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataflowGraph destination node output schema settings.
class const DataflowGraphDestinationSchemaSettingsResponse({
  /// Reference to the schema that describes the output of the transformation.
  final pulumi.Input<String?>? schemaRef,

  /// The format of the output data.
  required final pulumi.Input<String> serializationFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaRef': ?schemaRef,
      'serializationFormat': serializationFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaRef: pulumi.decodeOptionalInput(
        map['schemaRef'],
        pulumi.decodeString,
      ),
      serializationFormat: pulumi.decodeInput(
        map['serializationFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
