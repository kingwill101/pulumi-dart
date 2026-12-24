// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptionsPropertyDefinitionEnumTypeOptions({
  /// List of possible enum values.
  required final pulumi.Input<List<String>> possibleValues,

  /// Make sure the enum property value provided in the document is in the possile value list during document creation. The validation check runs by default.
  final pulumi.Input<bool?>? validationCheckDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'possibleValues': possibleValues,
      'validationCheckDisabled': ?validationCheckDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      possibleValues: pulumi.decodeInput(
        map['possibleValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validationCheckDisabled: pulumi.decodeOptionalInput(
        map['validationCheckDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
