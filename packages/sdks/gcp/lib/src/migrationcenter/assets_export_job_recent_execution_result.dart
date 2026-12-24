// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assets_export_job_recent_execution_result_error.dart';
import 'assets_export_job_recent_execution_result_output_file.dart';
import 'assets_export_job_recent_execution_result_signed_uri.dart';

class const AssetsExportJobRecentExecutionResult({
  /// (Output)
  /// The `Status` type defines a logical error model that is suitable for
  /// different programming environments, including REST APIs and RPC APIs. It is
  /// used by [gRPC](https://github.com/grpc). Each `Status` message contains
  /// three pieces of data: error code, error message, and error details.
  /// You can find out more about this error model and how to work with it in the
  /// [API Design Guide](https://cloud.google.com/apis/design/errors).
  /// Structure is documented below.
  final pulumi.Input<List<AssetsExportJobRecentExecutionResultError>?>? errors,

  /// (Output)
  /// Contains a list of output files.
  /// Structure is documented below.
  final pulumi.Input<List<AssetsExportJobRecentExecutionResultOutputFile>?>?
  outputFiles,

  /// (Output)
  /// List of signed URIs.
  /// Structure is documented below.
  final pulumi.Input<List<AssetsExportJobRecentExecutionResultSignedUri>?>?
  signedUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetsExportJobRecentExecutionResultError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outputFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetsExportJobRecentExecutionResultOutputFile>,
            List<Map<String, dynamic>>
          >(
            outputFiles,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultOutputFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'signedUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetsExportJobRecentExecutionResultSignedUri>,
            List<Map<String, dynamic>>
          >(
            signedUris,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultSignedUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultError.fromMap,
        ),
      ),
      outputFiles: pulumi.decodeOptionalInput(
        map['outputFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultOutputFile.fromMap,
        ),
      ),
      signedUris: pulumi.decodeOptionalInput(
        map['signedUris'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultSignedUri.fromMap,
        ),
      ),
    );
  }
}
