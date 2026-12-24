// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The full path to a volume that is to be migrated into ANF. Required for Migration volumes
class const RemotePathResponse({
  /// The Path to a ONTAP Host
  required final pulumi.Input<String> externalHostName,

  /// The name of a server on the ONTAP Host
  required final pulumi.Input<String> serverName,

  /// The name of a volume on the server
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalHostName': externalHostName,
      'serverName': serverName,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalHostName: pulumi.decodeInput(
        map['externalHostName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
