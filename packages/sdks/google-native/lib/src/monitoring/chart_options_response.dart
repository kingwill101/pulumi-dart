// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options to control visual rendering of a chart.
class const ChartOptionsResponse({
  /// Preview: Configures whether the charted values are shown on the horizontal or vertical axis. By default, values are represented the vertical axis. This is a preview feature and may be subject to change before final release.
  required final pulumi.Input<bool> displayHorizontal,

  /// The chart mode.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayHorizontal': displayHorizontal,
      'mode': mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayHorizontal: pulumi.decodeInput(
        map['displayHorizontal'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
