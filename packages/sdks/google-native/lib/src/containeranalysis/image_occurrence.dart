// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fingerprint.dart';
import 'layer.dart';

/// Details of the derived image portion of the DockerImage relationship. This image would be produced from a Dockerfile with FROM .
class const ImageOccurrence({
  /// The fingerprint of the derived image.
  required final pulumi.Input<Fingerprint> fingerprint,

  /// This contains layer-specific metadata, if populated it has length "distance" and is ordered with [distance] being the layer immediately following the base image and [1] being the final layer.
  final pulumi.Input<List<Layer>?>? layerInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fingerprint':
          pulumi.Input.mapInputValue<Fingerprint, Map<String, dynamic>>(
            fingerprint,
            (value) => value.toMap(),
          ),
      'layerInfo':
          ?pulumi.Input.mapOptionalInputValue<
            List<Layer>,
            List<Map<String, dynamic>>
          >(
            layerInfo,
            (value) => pulumi.Input.encodeList<Layer, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fingerprint: pulumi.decodeObjectInput(
        map['fingerprint'],
        Fingerprint.fromMap,
      ),
      layerInfo: pulumi.decodeOptionalInput(
        map['layerInfo'],
        (value) => pulumi.decodeObjectList(value, Layer.fromMap),
      ),
    );
  }
}
