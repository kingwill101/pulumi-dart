// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_folder_sink_args_doc}
/// Arguments for getFolderSink.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_folder_sink_args_doc}
class const GetFolderSinkArgs({
  required final pulumi.Input<String> folderId,
  required final pulumi.Input<String> sinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folderId': folderId, 'sinkId': sinkId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      sinkId: pulumi.decodeInput(map['sinkId'], pulumi.decodeString),
    );
  }
}
