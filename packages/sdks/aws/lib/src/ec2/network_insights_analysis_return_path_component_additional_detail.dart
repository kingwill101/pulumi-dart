// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_return_path_component_additional_detail_component.dart';

class const NetworkInsightsAnalysisReturnPathComponentAdditionalDetail({
  final pulumi.Input<String?>? additionalDetailType,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentAdditionalDetailComponent>?
  >?
  components,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetailType': ?additionalDetailType,
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NetworkInsightsAnalysisReturnPathComponentAdditionalDetailComponent
            >,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentAdditionalDetailComponent,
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
          NetworkInsightsAnalysisReturnPathComponentAdditionalDetailComponent
              .fromMap,
        ),
      ),
    );
  }
}
