// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The express custom setup of installing Azure PowerShell.
class const AzPowerShellSetupResponse({
  /// The type of custom setup.
  /// Expected value is 'AzPowerShellSetup'.
  required final pulumi.Input<String> type,

  /// The required version of Azure PowerShell to install.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
