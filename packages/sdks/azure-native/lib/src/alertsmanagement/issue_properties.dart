// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The issue properties
class const IssueProperties({
  /// The issue impact time (in UTC)
  required final pulumi.Input<String> impactTime,

  /// The issue severity
  required final pulumi.Input<String> severity,

  /// The issue status
  required final pulumi.Input<dynamic> status,

  /// The issue title
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'impactTime': impactTime,
      'severity': severity,
      'status': status,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      impactTime: pulumi.decodeInput(map['impactTime'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], (value) => value),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
