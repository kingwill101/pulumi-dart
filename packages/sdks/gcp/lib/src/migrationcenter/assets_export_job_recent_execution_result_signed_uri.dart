// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assets_export_job_recent_execution_result_signed_uri_signed_uri.dart';

class const AssetsExportJobRecentExecutionResultSignedUri({
  /// (Output)
  /// List of signed URIs.
  /// Structure is documented below.
  final pulumi.Input<
    List<AssetsExportJobRecentExecutionResultSignedUriSignedUri>?
  >?
  signedUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signedUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetsExportJobRecentExecutionResultSignedUriSignedUri>,
            List<Map<String, dynamic>>
          >(
            signedUris,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultSignedUriSignedUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signedUris: pulumi.decodeOptionalInput(
        map['signedUris'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultSignedUriSignedUri.fromMap,
        ),
      ),
    );
  }
}
