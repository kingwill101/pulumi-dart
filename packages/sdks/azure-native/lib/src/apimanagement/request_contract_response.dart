// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_contract_response.dart';
import 'representation_contract_response.dart';

/// Operation request details.
class const RequestContractResponse({
  /// Operation request description.
  final pulumi.Input<String?>? description,

  /// Collection of operation request headers.
  final pulumi.Input<List<ParameterContractResponse>?>? headers,

  /// Collection of operation request query parameters.
  final pulumi.Input<List<ParameterContractResponse>?>? queryParameters,

  /// Collection of operation request representations.
  final pulumi.Input<List<RepresentationContractResponse>?>? representations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterContractResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterContractResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterContractResponse>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterContractResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'representations':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepresentationContractResponse>,
            List<Map<String, dynamic>>
          >(
            representations,
            (value) =>
                pulumi.Input.encodeList<
                  RepresentationContractResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, ParameterContractResponse.fromMap),
      ),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) =>
            pulumi.decodeObjectList(value, ParameterContractResponse.fromMap),
      ),
      representations: pulumi.decodeOptionalInput(
        map['representations'],
        (value) => pulumi.decodeObjectList(
          value,
          RepresentationContractResponse.fromMap,
        ),
      ),
    );
  }
}
