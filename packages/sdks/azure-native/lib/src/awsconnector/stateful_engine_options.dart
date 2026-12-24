// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of StatefulEngineOptions
class const StatefulEngineOptions({
  /// Property ruleOrder
  final pulumi.Input<dynamic>? ruleOrder,

  /// Property streamExceptionPolicy
  final pulumi.Input<dynamic>? streamExceptionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleOrder': ?ruleOrder,
      'streamExceptionPolicy': ?streamExceptionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleOrder: pulumi.decodeOptionalInput(map['ruleOrder'], (value) => value),
      streamExceptionPolicy: pulumi.decodeOptionalInput(
        map['streamExceptionPolicy'],
        (value) => value,
      ),
    );
  }
}
