// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of StatefulEngineOptions
class const StatefulEngineOptionsResponse({
  /// Property ruleOrder
  final pulumi.Input<String?>? ruleOrder,

  /// Property streamExceptionPolicy
  final pulumi.Input<String?>? streamExceptionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleOrder': ?ruleOrder,
      'streamExceptionPolicy': ?streamExceptionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleOrder: pulumi.decodeOptionalInput(
        map['ruleOrder'],
        pulumi.decodeString,
      ),
      streamExceptionPolicy: pulumi.decodeOptionalInput(
        map['streamExceptionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
