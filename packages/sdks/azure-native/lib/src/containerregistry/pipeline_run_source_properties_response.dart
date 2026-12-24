// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class PipelineRunSourcePropertiesResponse {
  /// The name of the source.
  final pulumi.Input<String?>? name;

  /// The type of the source.
  final pulumi.Input<String?>? type;

  /// Creates a new [PipelineRunSourcePropertiesResponse].
  /// [name] The name of the source.
  /// [type] The type of the source.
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
