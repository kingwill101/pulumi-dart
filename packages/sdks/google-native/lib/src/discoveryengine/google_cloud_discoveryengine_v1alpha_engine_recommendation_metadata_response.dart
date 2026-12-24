// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information of a recommendation engine.
class const GoogleCloudDiscoveryengineV1alphaEngineRecommendationMetadataResponse({
  /// The state of data requirements for this engine: `DATA_OK` and `DATA_ERROR`. Engine cannot be trained if the data is in `DATA_ERROR` state. Engine can have `DATA_ERROR` state even if serving state is `ACTIVE`: engines were trained successfully before, but cannot be refreshed because the underlying engine no longer has sufficient data for training.
  required final pulumi.Input<String> dataState,

  /// The timestamp when the latest successful tune finished. Only applicable on Media Recommendation engines.
  required final pulumi.Input<String> lastTuneTime,

  /// The serving state of the engine: `ACTIVE`, `NOT_ACTIVE`.
  required final pulumi.Input<String> servingState,

  /// The latest tune operation id associated with the engine. Only applicable on Media Recommendation engines. If present, this operation id can be used to determine if there is an ongoing tune for this engine. To check the operation status, send the GetOperation request with this operation id in the engine resource format. If no tuning has happened for this engine, the string is empty.
  required final pulumi.Input<String> tuningOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataState': dataState,
      'lastTuneTime': lastTuneTime,
      'servingState': servingState,
      'tuningOperation': tuningOperation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataState: pulumi.decodeInput(map['dataState'], pulumi.decodeString),
      lastTuneTime: pulumi.decodeInput(
        map['lastTuneTime'],
        pulumi.decodeString,
      ),
      servingState: pulumi.decodeInput(
        map['servingState'],
        pulumi.decodeString,
      ),
      tuningOperation: pulumi.decodeInput(
        map['tuningOperation'],
        pulumi.decodeString,
      ),
    );
  }
}
