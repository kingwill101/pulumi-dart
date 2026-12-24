// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_return_path_component_additional_detail_component.dart';

class const GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetail({
  required final pulumi.Input<String> additionalDetailType,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetailComponent>
  >
  components,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetailType': additionalDetailType,
      'components':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetailComponent
            >,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetailComponent,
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
          GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetailComponent
              .fromMap,
        ),
      ),
    );
  }
}
