// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class PipelineRunTargetProperties {
  /// The name of the target.
  final pulumi.Input<String?>? name;

  /// The type of the target.
  final pulumi.Input<dynamic>? type;

  /// Creates a new [PipelineRunTargetProperties].
  /// [name] The name of the target.
  /// [type] The type of the target.
  new({this.name, pulumi.Input<dynamic>? type})
    : type = type ?? pulumi.Input.fromValue('AzureStorageBlob');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
