// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowDefaultRetention({
  /// Specifies the duration in milliseconds or as a string like '5 minutes'.
  final pulumi.Input<dynamic>? errorRetention,

  /// Specifies the duration in milliseconds or as a string like '5 minutes'.
  final pulumi.Input<dynamic>? successRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorRetention': ?errorRetention,
      'successRetention': ?successRetention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorRetention: pulumi.decodeOptionalInput(
        map['errorRetention'],
        (value) => value,
      ),
      successRetention: pulumi.decodeOptionalInput(
        map['successRetention'],
        (value) => value,
      ),
    );
  }
}
