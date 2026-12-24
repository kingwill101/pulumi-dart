// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_hashes_response.dart';
import 'time_span_response.dart';

/// An npm package uploaded to Artifact Registry using the NpmPackage directive.
class const UploadedNpmPackageResponse({
  /// Hash types and values of the npm package.
  required final pulumi.Input<FileHashesResponse> fileHashes,

  /// Stores timing information for pushing the specified artifact.
  required final pulumi.Input<TimeSpanResponse> pushTiming,

  /// URI of the uploaded npm package.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileHashes':
          pulumi.Input.mapInputValue<FileHashesResponse, Map<String, dynamic>>(
            fileHashes,
            (value) => value.toMap(),
          ),
      'pushTiming':
          pulumi.Input.mapInputValue<TimeSpanResponse, Map<String, dynamic>>(
            pushTiming,
            (value) => value.toMap(),
          ),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileHashes: pulumi.decodeObjectInput(
        map['fileHashes'],
        FileHashesResponse.fromMap,
      ),
      pushTiming: pulumi.decodeObjectInput(
        map['pushTiming'],
        TimeSpanResponse.fromMap,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
