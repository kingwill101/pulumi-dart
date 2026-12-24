// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_series_value_type_aiplatform_v1beta1.dart';

/// {@template pulumi_aiplatform_v1beta1_time_series_aiplatform_v1beta1_args_doc}
/// The set of arguments for TimeSeries.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_time_series_aiplatform_v1beta1_args_doc}
class const TimeSeriesAiplatformV1beta1Args({
  /// Description of this TensorboardTimeSeries.
  final pulumi.Input<String?>? description,

  /// User provided name of this TensorboardTimeSeries. This value should be unique among all TensorboardTimeSeries resources belonging to the same TensorboardRun resource (parent resource).
  required final pulumi.Input<String> displayName,

  /// Used to perform a consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final pulumi.Input<String?>? etag,
  required final pulumi.Input<String> experimentId,
  final pulumi.Input<String?>? location,

  /// Data of the current plugin, with the size limited to 65KB.
  final pulumi.Input<String?>? pluginData,

  /// Immutable. Name of the plugin this time series pertain to. Such as Scalar, Tensor, Blob
  final pulumi.Input<String?>? pluginName,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> runId,
  required final pulumi.Input<String> tensorboardId,

  /// Optional. The user specified unique ID to use for the TensorboardTimeSeries, which becomes the final component of the TensorboardTimeSeries's resource name. This value should match "a-z0-9{0, 127}"
  final pulumi.Input<String?>? tensorboardTimeSeriesId,

  /// Immutable. Type of TensorboardTimeSeries value.
  required final pulumi.Input<TimeSeriesValueTypeAiplatformV1beta1> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'etag': ?etag,
      'experimentId': experimentId,
      'location': ?location,
      'pluginData': ?pluginData,
      'pluginName': ?pluginName,
      'project': ?project,
      'runId': runId,
      'tensorboardId': tensorboardId,
      'tensorboardTimeSeriesId': ?tensorboardTimeSeriesId,
      'valueType':
          pulumi.Input.mapInputValue<
            TimeSeriesValueTypeAiplatformV1beta1,
            String
          >(valueType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      experimentId: pulumi.decodeInput(
        map['experimentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      pluginData: pulumi.decodeOptionalInput(
        map['pluginData'],
        pulumi.decodeString,
      ),
      pluginName: pulumi.decodeOptionalInput(
        map['pluginName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      runId: pulumi.decodeInput(map['runId'], pulumi.decodeString),
      tensorboardId: pulumi.decodeInput(
        map['tensorboardId'],
        pulumi.decodeString,
      ),
      tensorboardTimeSeriesId: pulumi.decodeOptionalInput(
        map['tensorboardTimeSeriesId'],
        pulumi.decodeString,
      ),
      valueType: pulumi.decodeEnumInput(
        map['valueType'],
        TimeSeriesValueTypeAiplatformV1beta1.fromValue,
      ),
    );
  }
}
