// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure IaaS VM workload-specific Health Details.
class const AzureIaaSVMHealthDetailsResponse({
  /// Health Code
  required final pulumi.Input<int> code,

  /// Health Message
  required final pulumi.Input<String> message,

  /// Health Recommended Actions
  required final pulumi.Input<List<String>> recommendations,

  /// Health Title
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'message': message,
      'recommendations': recommendations,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeInt),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      recommendations: pulumi.decodeInput(
        map['recommendations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
