// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an add vCenter request.
class const AddVCenterRequestProperties({
  /// The friendly name of the vCenter.
  final pulumi.Input<String?>? friendlyName,

  /// The IP address of the vCenter to be discovered.
  final pulumi.Input<String?>? ipAddress,

  /// The port number for discovery.
  final pulumi.Input<String?>? port,

  /// The process server Id from where the discovery is orchestrated.
  final pulumi.Input<String?>? processServerId,

  /// The account Id which has privileges to discover the vCenter.
  final pulumi.Input<String?>? runAsAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'friendlyName': ?friendlyName,
      'ipAddress': ?ipAddress,
      'port': ?port,
      'processServerId': ?processServerId,
      'runAsAccountId': ?runAsAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      processServerId: pulumi.decodeOptionalInput(
        map['processServerId'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
