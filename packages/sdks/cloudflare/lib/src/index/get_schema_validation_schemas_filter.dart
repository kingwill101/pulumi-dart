// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSchemaValidationSchemasFilter({
  /// Filter for enabled schemas
  final pulumi.Input<bool?>? validationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'validationEnabled': ?validationEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validationEnabled: pulumi.decodeOptionalInput(
        map['validationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
