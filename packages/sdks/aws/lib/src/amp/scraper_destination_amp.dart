// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScraperDestinationAmp({
  /// ARN of the prometheus workspace.
  required final pulumi.Input<String> workspaceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workspaceArn': workspaceArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workspaceArn: pulumi.decodeInput(
        map['workspaceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
