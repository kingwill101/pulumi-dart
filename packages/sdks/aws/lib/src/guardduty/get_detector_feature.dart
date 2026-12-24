// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_detector_feature_additional_configuration.dart';

class const GetDetectorFeature({
  /// Additional feature configuration.
  required final pulumi.Input<List<GetDetectorFeatureAdditionalConfiguration>>
  additionalConfigurations,

  /// Name of the detector feature.
  required final pulumi.Input<String> name,

  /// Current status of the detector.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfigurations':
          pulumi.Input.mapInputValue<
            List<GetDetectorFeatureAdditionalConfiguration>,
            List<Map<String, dynamic>>
          >(
            additionalConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDetectorFeatureAdditionalConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfigurations: pulumi.decodeInput(
        map['additionalConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDetectorFeatureAdditionalConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
