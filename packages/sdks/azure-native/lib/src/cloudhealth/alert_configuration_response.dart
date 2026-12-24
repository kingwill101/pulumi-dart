// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Alert configuration details
class const AlertConfigurationResponse({
  /// Optional list of action group resource IDs to be notified when the alert is triggered.
  final pulumi.Input<List<String>?>? actionGroupIds,

  /// The alert rule description.
  final pulumi.Input<String?>? description,

  /// The severity of triggered alert.
  required final pulumi.Input<String> severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupIds': ?actionGroupIds,
      'description': ?description,
      'severity': severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupIds: pulumi.decodeOptionalInput(
        map['actionGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
    );
  }
}
