// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NfsFileShareNfsFileShareDefaults({
  /// The Unix directory mode in the string form "nnnn". Defaults to `"0777"`.
  final pulumi.Input<String?>? directoryMode,

  /// The Unix file mode in the string form "nnnn". Defaults to `"0666"`.
  final pulumi.Input<String?>? fileMode,

  /// The default group ID for the file share (unless the files have another group ID specified). Defaults to `65534` (`nfsnobody`). Valid values: `0` through `4294967294`.
  final pulumi.Input<String?>? groupId,

  /// The default owner ID for the file share (unless the files have another owner ID specified). Defaults to `65534` (`nfsnobody`). Valid values: `0` through `4294967294`.
  final pulumi.Input<String?>? ownerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryMode': ?directoryMode,
      'fileMode': ?fileMode,
      'groupId': ?groupId,
      'ownerId': ?ownerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryMode: pulumi.decodeOptionalInput(
        map['directoryMode'],
        pulumi.decodeString,
      ),
      fileMode: pulumi.decodeOptionalInput(
        map['fileMode'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
    );
  }
}
