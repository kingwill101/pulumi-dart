// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options for how to validate and process properties on a resource.
class const ValidationOptionsResponseDeploymentmanagerV2beta({
  /// Customize how deployment manager will validate the resource against schema errors.
  required final pulumi.Input<String> schemaValidation,

  /// Specify what to do with extra properties when executing a request.
  required final pulumi.Input<String> undeclaredProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaValidation': schemaValidation,
      'undeclaredProperties': undeclaredProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaValidation: pulumi.decodeInput(
        map['schemaValidation'],
        pulumi.decodeString,
      ),
      undeclaredProperties: pulumi.decodeInput(
        map['undeclaredProperties'],
        pulumi.decodeString,
      ),
    );
  }
}
