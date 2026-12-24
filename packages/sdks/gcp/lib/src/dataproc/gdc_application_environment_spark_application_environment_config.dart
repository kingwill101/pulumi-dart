// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GdcApplicationEnvironmentSparkApplicationEnvironmentConfig({
  /// A map of default Spark properties to apply to workloads in this application environment. These defaults may be overridden by per-application properties.
  final pulumi.Input<Map<String, String>?>? defaultProperties,

  /// The default Dataproc version to use for applications submitted to this application environment
  final pulumi.Input<String?>? defaultVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultProperties': ?defaultProperties,
      'defaultVersion': ?defaultVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultProperties: pulumi.decodeOptionalInput(
        map['defaultProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultVersion: pulumi.decodeOptionalInput(
        map['defaultVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
