// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class PipelineRunTargetPropertiesResponse {
  /// The name of the target.
  final pulumi.Input<String?>? name;

  /// The type of the target.
  final pulumi.Input<String?>? type;

  /// Creates a new [PipelineRunTargetPropertiesResponse].
  /// [name] The name of the target.
  /// [type] The type of the target.
  new({this.name, pulumi.Input<String?>? type})
    : type = type ?? pulumi.Input.fromValue('AzureStorageBlob');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
