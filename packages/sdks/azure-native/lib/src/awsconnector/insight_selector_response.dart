// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InsightSelector
class const InsightSelectorResponse({
  /// The type of insight to log on a trail.
  final pulumi.Input<String?>? insightType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'insightType': ?insightType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insightType: pulumi.decodeOptionalInput(
        map['insightType'],
        pulumi.decodeString,
      ),
    );
  }
}
