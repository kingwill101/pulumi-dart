// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SessionTemplateRuntimeConfig({
  /// Optional custom container image for the job runtime environment. If not specified, a default container image will be used.
  final pulumi.Input<String?>? containerImage,

  /// (Output)
  /// A mapping of property names to values, which are used to configure workload execution.
  final pulumi.Input<Map<String, String>?>? effectiveProperties,

  /// A mapping of property names to values, which are used to configure workload execution.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Version of the session runtime.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImage': ?containerImage,
      'effectiveProperties': ?effectiveProperties,
      'properties': ?properties,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImage: pulumi.decodeOptionalInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      effectiveProperties: pulumi.decodeOptionalInput(
        map['effectiveProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
