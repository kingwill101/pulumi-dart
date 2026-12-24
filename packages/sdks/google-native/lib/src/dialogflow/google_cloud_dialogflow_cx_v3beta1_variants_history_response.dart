// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_version_variants_response.dart';

/// The history of variants update.
class const GoogleCloudDialogflowCxV3beta1VariantsHistoryResponse({
  /// Update time of the variants.
  required final pulumi.Input<String> updateTime,

  /// The flow versions as the variants.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1VersionVariantsResponse
  >
  versionVariants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateTime': updateTime,
      'versionVariants':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1VersionVariantsResponse,
            Map<String, dynamic>
          >(versionVariants, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
      versionVariants: pulumi.decodeObjectInput(
        map['versionVariants'],
        GoogleCloudDialogflowCxV3beta1VersionVariantsResponse.fromMap,
      ),
    );
  }
}
