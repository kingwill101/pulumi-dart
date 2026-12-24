// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_metadata_response.dart';
import 'sdkinfo_response.dart';

/// RuntimeMetadata describing a runtime environment.
class const RuntimeMetadataResponse({
  /// The parameters for the template.
  required final pulumi.Input<List<ParameterMetadataResponse>> parameters,

  /// SDK Info for the template.
  required final pulumi.Input<SDKInfoResponse> sdkInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            List<ParameterMetadataResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterMetadataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sdkInfo':
          pulumi.Input.mapInputValue<SDKInfoResponse, Map<String, dynamic>>(
            sdkInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, ParameterMetadataResponse.fromMap),
      ),
      sdkInfo: pulumi.decodeObjectInput(
        map['sdkInfo'],
        SDKInfoResponse.fromMap,
      ),
    );
  }
}
