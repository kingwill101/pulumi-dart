// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_version_variants_variant_response.dart';

/// A list of flow version variants.
class const GoogleCloudDialogflowCxV3VersionVariantsResponse({
  /// A list of flow version variants.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3VersionVariantsVariantResponse>
  >
  variants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variants':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3VersionVariantsVariantResponse>,
            List<Map<String, dynamic>>
          >(
            variants,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3VersionVariantsVariantResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variants: pulumi.decodeInput(
        map['variants'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3VersionVariantsVariantResponse.fromMap,
        ),
      ),
    );
  }
}
