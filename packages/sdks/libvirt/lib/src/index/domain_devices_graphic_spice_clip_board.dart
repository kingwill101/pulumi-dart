// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicSpiceClipBoard({
  /// Determines whether the copy-paste functionality is enabled for the Spice clipboard.
  required final pulumi.Input<String> copyPaste,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'copyPaste': copyPaste};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyPaste: pulumi.decodeInput(map['copyPaste'], pulumi.decodeString),
    );
  }
}
