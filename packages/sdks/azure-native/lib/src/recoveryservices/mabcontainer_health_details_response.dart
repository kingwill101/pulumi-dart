// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MAB workload-specific Health Details.
class const MABContainerHealthDetailsResponse({
  /// Health Code
  final pulumi.Input<int?>? code,

  /// Health Message
  final pulumi.Input<String?>? message,

  /// Health Recommended Actions
  final pulumi.Input<List<String>?>? recommendations,

  /// Health Title
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'message': ?message,
      'recommendations': ?recommendations,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeInt),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      recommendations: pulumi.decodeOptionalInput(
        map['recommendations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
