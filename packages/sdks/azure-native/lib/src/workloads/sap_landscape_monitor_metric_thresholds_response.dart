// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the Threshold Values for Top Metrics Health.
class const SapLandscapeMonitorMetricThresholdsResponse({
  /// Gets or sets the threshold value for Green.
  final pulumi.Input<double?>? green,

  /// Gets or sets the name of the threshold.
  final pulumi.Input<String?>? name,

  /// Gets or sets the threshold value for Red.
  final pulumi.Input<double?>? red,

  /// Gets or sets the threshold value for Yellow.
  final pulumi.Input<double?>? yellow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'green': ?green,
      'name': ?name,
      'red': ?red,
      'yellow': ?yellow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      green: pulumi.decodeOptionalInput(map['green'], pulumi.decodeNumber),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      red: pulumi.decodeOptionalInput(map['red'], pulumi.decodeNumber),
      yellow: pulumi.decodeOptionalInput(map['yellow'], pulumi.decodeNumber),
    );
  }
}
