// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_contract_response.dart';
import 'representation_contract_response.dart';

/// Operation response details.
class const ResponseContractResponse({
  /// Operation response description.
  final pulumi.Input<String?>? description,

  /// Collection of operation response headers.
  final pulumi.Input<List<ParameterContractResponse>?>? headers,

  /// Collection of operation response representations.
  final pulumi.Input<List<RepresentationContractResponse>?>? representations,

  /// Operation response HTTP status code.
  required final pulumi.Input<int> statusCode,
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
      'statusCode': statusCode,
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
      representations: pulumi.decodeOptionalInput(
        map['representations'],
        (value) => pulumi.decodeObjectList(
          value,
          RepresentationContractResponse.fromMap,
        ),
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
    );
  }
}
