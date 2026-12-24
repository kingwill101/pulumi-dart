// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_forward_path_component_additional_detail_component.dart';

class const NetworkInsightsAnalysisForwardPathComponentAdditionalDetail({
  final pulumi.Input<String?>? additionalDetailType,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentAdditionalDetailComponent>?
  >?
  components,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetailType': ?additionalDetailType,
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NetworkInsightsAnalysisForwardPathComponentAdditionalDetailComponent
            >,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentAdditionalDetailComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDetailType: pulumi.decodeOptionalInput(
        map['additionalDetailType'],
        pulumi.decodeString,
      ),
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentAdditionalDetailComponent
              .fromMap,
        ),
      ),
    );
  }
}
