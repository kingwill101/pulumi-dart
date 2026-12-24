// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_information_response.dart';

class const FilterRuleResponse({
  /// The endpoint information.
  final pulumi.Input<List<EndpointInformationResponse>?>? endpointInformation,

  /// The filter query.
  final pulumi.Input<String?>? filterQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointInformation':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointInformationResponse>,
            List<Map<String, dynamic>>
          >(
            endpointInformation,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointInformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filterQuery': ?filterQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointInformation: pulumi.decodeOptionalInput(
        map['endpointInformation'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointInformationResponse.fromMap),
      ),
      filterQuery: pulumi.decodeOptionalInput(
        map['filterQuery'],
        pulumi.decodeString,
      ),
    );
  }
}
