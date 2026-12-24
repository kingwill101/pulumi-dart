// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fingerprint_containeranalysis_v1alpha1.dart';
import 'layer_containeranalysis_v1alpha1.dart';

/// Derived describes the derived image portion (Occurrence) of the DockerImage relationship. This image would be produced from a Dockerfile with FROM .
class const Derived({
  /// The fingerprint of the derived image.
  final pulumi.Input<FingerprintContaineranalysisV1alpha1?>? fingerprint,

  /// This contains layer-specific metadata, if populated it has length "distance" and is ordered with [distance] being the layer immediately following the base image and [1] being the final layer.
  final pulumi.Input<List<LayerContaineranalysisV1alpha1>?>? layerInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            FingerprintContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(fingerprint, (value) => value.toMap()),
      'layerInfo':
          ?pulumi.Input.mapOptionalInputValue<
            List<LayerContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            layerInfo,
            (value) =>
                pulumi.Input.encodeList<
                  LayerContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fingerprint: pulumi.decodeOptionalObjectInput(
        map['fingerprint'],
        FingerprintContaineranalysisV1alpha1.fromMap,
      ),
      layerInfo: pulumi.decodeOptionalInput(
        map['layerInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          LayerContaineranalysisV1alpha1.fromMap,
        ),
      ),
    );
  }
}
