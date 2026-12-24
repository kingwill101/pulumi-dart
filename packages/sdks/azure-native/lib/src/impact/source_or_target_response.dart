// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource details
class const SourceOrTargetResponse({
  /// Azure resource id, example /subscription/{subscription}/resourceGroup/{rg}/Microsoft.compute/virtualMachine/{vmName}
  final pulumi.Input<String?>? azureResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'azureResourceId': ?azureResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceId: pulumi.decodeOptionalInput(
        map['azureResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
