// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerApprovalConfig({
  /// Whether or not approval is needed. If this is set on a build, it will become pending when run,
  /// and will need to be explicitly approved to start.
  final pulumi.Input<bool?>? approvalRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'approvalRequired': ?approvalRequired};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRequired: pulumi.decodeOptionalInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
    );
  }
}
