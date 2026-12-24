// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterGkeAutoUpgradeConfig({
  /// The selected auto-upgrade patch type. Accepted values are:
  /// * ACCELERATED: Upgrades to the latest available patch version in a given minor and release channel.
  required final pulumi.Input<String> patchMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'patchMode': patchMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      patchMode: pulumi.decodeInput(map['patchMode'], pulumi.decodeString),
    );
  }
}
