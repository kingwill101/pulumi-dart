// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_san_volume_properties_response.dart';

/// Properties of the volume
class const VolumeTypeResponse({
  /// Properties of the ElasticSAN iSCSI target
  required final pulumi.Input<ElasticSanVolumePropertiesResponse> elasticSan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticSan':
          pulumi.Input.mapInputValue<
            ElasticSanVolumePropertiesResponse,
            Map<String, dynamic>
          >(elasticSan, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticSan: pulumi.decodeObjectInput(
        map['elasticSan'],
        ElasticSanVolumePropertiesResponse.fromMap,
      ),
    );
  }
}
