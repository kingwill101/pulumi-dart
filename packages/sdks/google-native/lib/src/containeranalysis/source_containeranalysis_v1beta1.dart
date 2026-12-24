// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_context_containeranalysis_v1beta1.dart';

/// Source describes the location of the source used for the build.
class const SourceContaineranalysisV1beta1({
  /// If provided, some of the source code used for the build may be found in these locations, in the case where the source repository had multiple remotes or submodules. This list will not include the context specified in the context field.
  final pulumi.Input<List<SourceContextContaineranalysisV1beta1>?>?
  additionalContexts,

  /// If provided, the input binary artifacts for the build came from this location.
  final pulumi.Input<String?>? artifactStorageSourceUri,

  /// If provided, the source code used for the build came from this location.
  final pulumi.Input<SourceContextContaineranalysisV1beta1?>? context,

  /// Hash(es) of the build source, which can be used to verify that the original source integrity was maintained in the build. The keys to this map are file paths used as build source and the values contain the hash values for those files. If the build source came in a single package such as a gzipped tarfile (.tar.gz), the FileHash will be for the single path to that file.
  final pulumi.Input<Map<String, String>?>? fileHashes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalContexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<SourceContextContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            additionalContexts,
            (value) =>
                pulumi.Input.encodeList<
                  SourceContextContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'artifactStorageSourceUri': ?artifactStorageSourceUri,
      'context':
          ?pulumi.Input.mapOptionalInputValue<
            SourceContextContaineranalysisV1beta1,
            Map<String, dynamic>
          >(context, (value) => value.toMap()),
      'fileHashes': ?fileHashes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalContexts: pulumi.decodeOptionalInput(
        map['additionalContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          SourceContextContaineranalysisV1beta1.fromMap,
        ),
      ),
      artifactStorageSourceUri: pulumi.decodeOptionalInput(
        map['artifactStorageSourceUri'],
        pulumi.decodeString,
      ),
      context: pulumi.decodeOptionalObjectInput(
        map['context'],
        SourceContextContaineranalysisV1beta1.fromMap,
      ),
      fileHashes: pulumi.decodeOptionalInput(
        map['fileHashes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
