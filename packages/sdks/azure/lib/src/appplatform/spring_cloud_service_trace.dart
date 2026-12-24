// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudServiceTrace({
  /// The connection string used for Application Insights.
  final pulumi.Input<String?>? connectionString,

  /// The sampling rate of Application Insights Agent. Must be between `0.0` and `100.0`. Defaults to `10.0`.
  final pulumi.Input<double?>? sampleRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'sampleRate': ?sampleRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      sampleRate: pulumi.decodeOptionalInput(
        map['sampleRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
