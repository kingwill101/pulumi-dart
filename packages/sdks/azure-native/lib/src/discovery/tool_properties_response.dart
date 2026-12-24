// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Discovery Tool list item properties
class const ToolPropertiesResponse({
  /// The JSON content for defining a resource
  required final pulumi.Input<dynamic> definitionContent,

  /// Environment variables to make available
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// The version of a resource definition
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitionContent': definitionContent,
      'environmentVariables': ?environmentVariables,
      'provisioningState': provisioningState,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitionContent: pulumi.decodeInput(
        map['definitionContent'],
        (value) => value,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
