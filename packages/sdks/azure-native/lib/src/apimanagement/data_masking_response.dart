// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_masking_entity_response.dart';

class const DataMaskingResponse({
  /// Masking settings for headers
  final pulumi.Input<List<DataMaskingEntityResponse>?>? headers,

  /// Masking settings for Url query parameters
  final pulumi.Input<List<DataMaskingEntityResponse>?>? queryParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataMaskingEntityResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  DataMaskingEntityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataMaskingEntityResponse>,
            List<Map<String, dynamic>>
          >(
            queryParams,
            (value) =>
                pulumi.Input.encodeList<
                  DataMaskingEntityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, DataMaskingEntityResponse.fromMap),
      ),
      queryParams: pulumi.decodeOptionalInput(
        map['queryParams'],
        (value) =>
            pulumi.decodeObjectList(value, DataMaskingEntityResponse.fromMap),
      ),
    );
  }
}
