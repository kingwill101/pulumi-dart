// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NFS Azure File Properties.
class const NfsAzureFileProperties({
  /// Access mode for storage
  final pulumi.Input<dynamic>? accessMode,

  /// Server for NFS azure file.
  final pulumi.Input<String?>? server,

  /// NFS Azure file share name.
  final pulumi.Input<String?>? shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'server': ?server,
      'shareName': ?shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptionalInput(
        map['accessMode'],
        (value) => value,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
    );
  }
}
