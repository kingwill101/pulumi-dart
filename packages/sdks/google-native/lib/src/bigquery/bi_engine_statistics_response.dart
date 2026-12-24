// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bi_engine_reason_response.dart';

class const BiEngineStatisticsResponse({
  /// Specifies which mode of BI Engine acceleration was performed (if any).
  required final pulumi.Input<String> accelerationMode,

  /// Specifies which mode of BI Engine acceleration was performed (if any).
  required final pulumi.Input<String> biEngineMode,

  /// In case of DISABLED or PARTIAL bi_engine_mode, these contain the explanatory reasons as to why BI Engine could not accelerate. In case the full query was accelerated, this field is not populated.
  required final pulumi.Input<List<BiEngineReasonResponse>> biEngineReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerationMode': accelerationMode,
      'biEngineMode': biEngineMode,
      'biEngineReasons':
          pulumi.Input.mapInputValue<
            List<BiEngineReasonResponse>,
            List<Map<String, dynamic>>
          >(
            biEngineReasons,
            (value) =>
                pulumi.Input.encodeList<
                  BiEngineReasonResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerationMode: pulumi.decodeInput(
        map['accelerationMode'],
        pulumi.decodeString,
      ),
      biEngineMode: pulumi.decodeInput(
        map['biEngineMode'],
        pulumi.decodeString,
      ),
      biEngineReasons: pulumi.decodeInput(
        map['biEngineReasons'],
        (value) =>
            pulumi.decodeObjectList(value, BiEngineReasonResponse.fromMap),
      ),
    );
  }
}
