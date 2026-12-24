// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fingerprint_response.dart';
import 'layer_response.dart';

/// Details of the derived image portion of the DockerImage relationship. This image would be produced from a Dockerfile with FROM .
class const ImageOccurrenceResponse({
  /// This contains the base image URL for the derived image occurrence.
  required final pulumi.Input<String> baseResourceUrl,

  /// The number of layers by which this image differs from the associated image basis.
  required final pulumi.Input<int> distance,

  /// The fingerprint of the derived image.
  required final pulumi.Input<FingerprintResponse> fingerprint,

  /// This contains layer-specific metadata, if populated it has length "distance" and is ordered with [distance] being the layer immediately following the base image and [1] being the final layer.
  required final pulumi.Input<List<LayerResponse>> layerInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseResourceUrl': baseResourceUrl,
      'distance': distance,
      'fingerprint':
          pulumi.Input.mapInputValue<FingerprintResponse, Map<String, dynamic>>(
            fingerprint,
            (value) => value.toMap(),
          ),
      'layerInfo':
          pulumi.Input.mapInputValue<
            List<LayerResponse>,
            List<Map<String, dynamic>>
          >(
            layerInfo,
            (value) =>
                pulumi.Input.encodeList<LayerResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseResourceUrl: pulumi.decodeInput(
        map['baseResourceUrl'],
        pulumi.decodeString,
      ),
      distance: pulumi.decodeInput(map['distance'], pulumi.decodeInt),
      fingerprint: pulumi.decodeObjectInput(
        map['fingerprint'],
        FingerprintResponse.fromMap,
      ),
      layerInfo: pulumi.decodeInput(
        map['layerInfo'],
        (value) => pulumi.decodeObjectList(value, LayerResponse.fromMap),
      ),
    );
  }
}
