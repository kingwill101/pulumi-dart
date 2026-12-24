// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateJobTemplateDataJobDriverSparkSqlJobDriver({
  /// The SQL file to be executed.
  final pulumi.Input<String?>? entryPoint,

  /// The Spark parameters to be included in the Spark SQL command.
  final pulumi.Input<String?>? sparkSqlParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entryPoint': ?entryPoint,
      'sparkSqlParameters': ?sparkSqlParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entryPoint: pulumi.decodeOptionalInput(
        map['entryPoint'],
        pulumi.decodeString,
      ),
      sparkSqlParameters: pulumi.decodeOptionalInput(
        map['sparkSqlParameters'],
        pulumi.decodeString,
      ),
    );
  }
}
