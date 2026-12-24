// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for Helm operator.
class const HelmOperatorPropertiesResponse({
  /// Values override for the operator Helm chart.
  final pulumi.Input<String?>? chartValues,

  /// Version of the operator Helm chart.
  final pulumi.Input<String?>? chartVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartValues': ?chartValues,
      'chartVersion': ?chartVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartValues: pulumi.decodeOptionalInput(
        map['chartValues'],
        pulumi.decodeString,
      ),
      chartVersion: pulumi.decodeOptionalInput(
        map['chartVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
