// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the On Premise resource that was assessed
class const OnPremiseResourceDetailsResponse({
  /// The name of the machine
  required final pulumi.Input<String> machineName,

  /// The platform where the assessed resource resides
  /// Expected value is 'OnPremise'.
  required final pulumi.Input<String> source,

  /// The oms agent Id installed on the machine
  required final pulumi.Input<String> sourceComputerId,

  /// The unique Id of the machine
  required final pulumi.Input<String> vmuuid,

  /// Azure resource Id of the workspace the machine is attached to
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineName': machineName,
      'source': source,
      'sourceComputerId': sourceComputerId,
      'vmuuid': vmuuid,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      sourceComputerId: pulumi.decodeInput(
        map['sourceComputerId'],
        pulumi.decodeString,
      ),
      vmuuid: pulumi.decodeInput(map['vmuuid'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
