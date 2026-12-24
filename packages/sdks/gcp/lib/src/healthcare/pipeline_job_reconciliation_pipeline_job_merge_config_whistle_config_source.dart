// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineJobReconciliationPipelineJobMergeConfigWhistleConfigSource({
  /// Directory path where all the Whistle files are located.
  /// Example: gs://{bucket-id}/{path/to/import-root/dir}
  required final pulumi.Input<String> importUriPrefix,

  /// Main configuration file which has the entrypoint or the root function.
  /// Example: gs://{bucket-id}/{path/to/import-root/dir}/entrypoint-file-name.wstl.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'importUriPrefix': importUriPrefix, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importUriPrefix: pulumi.decodeInput(
        map['importUriPrefix'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
