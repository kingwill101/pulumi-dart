// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The schema source information.
class const GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSourceResponse({
  /// The schema name in the source.
  required final pulumi.Input<String> name,

  /// The Doc AI processor type name.
  required final pulumi.Input<String> processorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'processorType': processorType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      processorType: pulumi.decodeInput(
        map['processorType'],
        pulumi.decodeString,
      ),
    );
  }
}
