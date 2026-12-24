// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data specific to GlusterFS.
class const GlusterFsSectionResponse({
  /// The server address of one of the servers that hosts the GlusterFS. Can be either the IP address or server name.
  required final pulumi.Input<String> serverAddress,

  /// The name of the created GlusterFS volume.
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverAddress': serverAddress,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverAddress: pulumi.decodeInput(
        map['serverAddress'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
