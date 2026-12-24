// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'internal_metadata_properties_response.dart';

/// Connection properties inside pipeline
class const PipelineConnectionResponseProperties({
  /// Internal metadata of the connection inside pipeline.
  final pulumi.Input<InternalMetadataPropertiesResponse?>? internalMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internalMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            InternalMetadataPropertiesResponse,
            Map<String, dynamic>
          >(internalMetadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internalMetadata: pulumi.decodeOptionalObjectInput(
        map['internalMetadata'],
        InternalMetadataPropertiesResponse.fromMap,
      ),
    );
  }
}
