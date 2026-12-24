// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_version_variants_variant.dart';

/// A list of flow version variants.
class const GoogleCloudDialogflowCxV3VersionVariants({
  /// A list of flow version variants.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3VersionVariantsVariant>?>?
  variants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variants':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3VersionVariantsVariant>,
            List<Map<String, dynamic>>
          >(
            variants,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3VersionVariantsVariant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variants: pulumi.decodeOptionalInput(
        map['variants'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3VersionVariantsVariant.fromMap,
        ),
      ),
    );
  }
}
