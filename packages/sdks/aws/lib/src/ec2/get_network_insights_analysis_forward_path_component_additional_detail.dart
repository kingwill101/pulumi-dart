// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_forward_path_component_additional_detail_component.dart';

class const GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetail({
  required final pulumi.Input<String> additionalDetailType,
  required final pulumi.Input<
    List<
      GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetailComponent
    >
  >
  components,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetailType': additionalDetailType,
      'components':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetailComponent
            >,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetailComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDetailType: pulumi.decodeInput(
        map['additionalDetailType'],
        pulumi.decodeString,
      ),
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetailComponent
              .fromMap,
        ),
      ),
    );
  }
}
