// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'download_request.dart';

/// Represents the properties of Download Os job.
class const DownloadOsJobProperties({
  /// Deployment mode to trigger job.
  final pulumi.Input<dynamic>? deploymentMode,

  /// Download OS request.
  required final pulumi.Input<DownloadRequest> downloadRequest,

  /// Job Type supported.
  /// Expected value is 'DownloadOs'.
  required final pulumi.Input<String> jobType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentMode': ?deploymentMode,
      'downloadRequest':
          pulumi.Input.mapInputValue<DownloadRequest, Map<String, dynamic>>(
            downloadRequest,
            (value) => value.toMap(),
          ),
      'jobType': jobType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        (value) => value,
      ),
      downloadRequest: pulumi.decodeObjectInput(
        map['downloadRequest'],
        DownloadRequest.fromMap,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
    );
  }
}
