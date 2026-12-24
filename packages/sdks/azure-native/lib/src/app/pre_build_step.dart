// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_get.dart';

/// Model representing a pre-build step.
class const PreBuildStep({
  /// Description of the pre-build step.
  final pulumi.Input<String?>? description,

  /// Http get request to send before the build.
  final pulumi.Input<HttpGet?>? httpGet,

  /// List of custom commands to run.
  final pulumi.Input<List<String>?>? scripts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<HttpGet, Map<String, dynamic>>(
            httpGet,
            (value) => value.toMap(),
          ),
      'scripts': ?scripts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        HttpGet.fromMap,
      ),
      scripts: pulumi.decodeOptionalInput(
        map['scripts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
