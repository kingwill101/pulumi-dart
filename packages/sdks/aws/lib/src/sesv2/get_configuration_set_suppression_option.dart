// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationSetSuppressionOption({
  /// List that contains the reasons that email addresses are automatically added to the suppression list for your account.
  required final pulumi.Input<List<String>> suppressedReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'suppressedReasons': suppressedReasons};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      suppressedReasons: pulumi.decodeInput(
        map['suppressedReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
