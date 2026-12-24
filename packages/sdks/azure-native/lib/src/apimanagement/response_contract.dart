// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_contract.dart';
import 'representation_contract.dart';

/// Operation response details.
class const ResponseContract({
  /// Operation response description.
  final pulumi.Input<String?>? description,

  /// Collection of operation response headers.
  final pulumi.Input<List<ParameterContract>?>? headers,

  /// Collection of operation response representations.
  final pulumi.Input<List<RepresentationContract>?>? representations,

  /// Operation response HTTP status code.
  required final pulumi.Input<int> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterContract>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterContract,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'representations':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepresentationContract>,
            List<Map<String, dynamic>>
          >(
            representations,
            (value) =>
                pulumi.Input.encodeList<
                  RepresentationContract,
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
        (value) => pulumi.decodeObjectList(value, ParameterContract.fromMap),
      ),
      representations: pulumi.decodeOptionalInput(
        map['representations'],
        (value) =>
            pulumi.decodeObjectList(value, RepresentationContract.fromMap),
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
    );
  }
}
