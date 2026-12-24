// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Error Detail class which encapsulates Code, Message and Recommendations.
class const ErrorDetailResponse({
  /// Error code.
  required final pulumi.Input<String> code,

  /// Error Message related to the Code.
  required final pulumi.Input<String> message,

  /// List of recommendation strings.
  required final pulumi.Input<List<String>> recommendations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'message': message,
      'recommendations': recommendations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      recommendations: pulumi.decodeInput(
        map['recommendations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
