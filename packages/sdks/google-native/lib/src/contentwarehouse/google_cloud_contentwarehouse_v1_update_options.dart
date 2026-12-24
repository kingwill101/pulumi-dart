// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_merge_fields_options.dart';
import 'google_cloud_contentwarehouse_v1_update_options_update_type.dart';

/// Options for Update operations.
class const GoogleCloudContentwarehouseV1UpdateOptions({
  /// Options for merging.
  final pulumi.Input<GoogleCloudContentwarehouseV1MergeFieldsOptions?>?
  mergeFieldsOptions,

  /// Field mask for merging Document fields. For the `FieldMask` definition, see https://developers.google.com/protocol-buffers/docs/reference/google.protobuf#fieldmask
  final pulumi.Input<String?>? updateMask,

  /// Type for update.
  final pulumi.Input<GoogleCloudContentwarehouseV1UpdateOptionsUpdateType?>?
  updateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mergeFieldsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1MergeFieldsOptions,
            Map<String, dynamic>
          >(mergeFieldsOptions, (value) => value.toMap()),
      'updateMask': ?updateMask,
      'updateType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1UpdateOptionsUpdateType,
            String
          >(updateType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mergeFieldsOptions: pulumi.decodeOptionalObjectInput(
        map['mergeFieldsOptions'],
        GoogleCloudContentwarehouseV1MergeFieldsOptions.fromMap,
      ),
      updateMask: pulumi.decodeOptionalInput(
        map['updateMask'],
        pulumi.decodeString,
      ),
      updateType: pulumi.decodeEnumOptionalInput(
        map['updateType'],
        GoogleCloudContentwarehouseV1UpdateOptionsUpdateType.fromValue,
      ),
    );
  }
}
