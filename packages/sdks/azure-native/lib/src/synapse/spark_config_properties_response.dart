// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SparkConfig Properties for a Big Data pool powered by Apache Spark
class const SparkConfigPropertiesResponse({
  /// The type of the spark config properties file.
  final pulumi.Input<String?>? configurationType,

  /// The spark config properties.
  final pulumi.Input<String?>? content,

  /// The filename of the spark config properties file.
  final pulumi.Input<String?>? filename,

  /// The last update time of the spark config properties file.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationType': ?configurationType,
      'content': ?content,
      'filename': ?filename,
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationType: pulumi.decodeOptionalInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
