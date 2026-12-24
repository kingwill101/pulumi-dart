// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_version_variants_variant_response.dart';

/// A list of flow version variants.
class const GoogleCloudDialogflowCxV3beta1VersionVariantsResponse({
  /// A list of flow version variants.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1VersionVariantsVariantResponse>
  >
  variants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variants':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1VersionVariantsVariantResponse>,
            List<Map<String, dynamic>>
          >(
            variants,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1VersionVariantsVariantResponse,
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
          GoogleCloudDialogflowCxV3beta1VersionVariantsVariantResponse.fromMap,
        ),
      ),
    );
  }
}
