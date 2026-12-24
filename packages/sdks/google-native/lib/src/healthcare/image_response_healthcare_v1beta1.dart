// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Raw bytes representing consent artifact content.
class const ImageResponseHealthcareV1beta1({
  /// Input only. Points to a Cloud Storage URI containing the consent artifact content. The URI must be in the following format: `gs://{bucket_id}/{object_id}`. The Cloud Healthcare API service account must have the `roles/storage.objectViewer` Cloud IAM role for this Cloud Storage location. The consent artifact content at this URI is copied to a Cloud Storage location managed by the Cloud Healthcare API. Responses to fetching requests return the consent artifact content in raw_bytes.
  required final pulumi.Input<String> gcsUri,

  /// Consent artifact content represented as a stream of bytes. This field is populated when returned in GetConsentArtifact response, but not included in CreateConsentArtifact and ListConsentArtifact response.
  required final pulumi.Input<String> rawBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gcsUri': gcsUri, 'rawBytes': rawBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcsUri: pulumi.decodeInput(map['gcsUri'], pulumi.decodeString),
      rawBytes: pulumi.decodeInput(map['rawBytes'], pulumi.decodeString),
    );
  }
}
