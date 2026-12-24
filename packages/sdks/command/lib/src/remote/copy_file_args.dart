// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection.dart';

/// {@template pulumi_remote_copy_file_args_doc}
/// The set of arguments for CopyFile.
/// {@endtemplate}
/// {@macro pulumi_remote_copy_file_args_doc}
class const CopyFileArgs({
  /// The parameters with which to connect to the remote host.
  required final pulumi.Input<Connection> connection,

  /// The path of the file to be copied.
  required final pulumi.Input<String> localPath,

  /// The destination path in the remote host.
  required final pulumi.Input<String> remotePath,

  /// Trigger replacements on changes to this input.
  final pulumi.Input<List<dynamic>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          pulumi.Input.mapInputValue<Connection, Map<String, dynamic>>(
            connection,
            (value) => value.toMap(),
          ),
      'localPath': localPath,
      'remotePath': remotePath,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeObjectInput(
        map['connection'],
        Connection.fromMap,
      ),
      localPath: pulumi.decodeInput(map['localPath'], pulumi.decodeString),
      remotePath: pulumi.decodeInput(map['remotePath'], pulumi.decodeString),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
