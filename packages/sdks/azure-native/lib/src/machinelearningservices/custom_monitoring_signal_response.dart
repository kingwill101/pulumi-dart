import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_metric_threshold_response.dart';
import 'custom_model_job_input_response.dart';
import 'fixed_input_data_response.dart';
import 'literal_job_input_response.dart';
import 'mlflow_model_job_input_response.dart';
import 'mltable_job_input_response.dart';
import 'rolling_input_data_response.dart';
import 'static_input_data_response.dart';
import 'triton_model_job_input_response.dart';
import 'uri_file_job_input_response.dart';
import 'uri_folder_job_input_response.dart';

class const CustomMonitoringSignalResponse({
  /// [Required] Reference to the component asset used to calculate the custom metrics.
  required final pulumi.Input<String> componentId,

  /// Monitoring assets to take as input. Key is the component input port name, value is the data asset.
  final pulumi.Input<Map<String, dynamic>?>? inputAssets,

  /// Extra component parameters to take as input. Key is the component literal input port name, value is the parameter value.
  final pulumi.Input<Map<String, dynamic>?>? inputs,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<List<CustomMetricThresholdResponse>>
  metricThresholds,

  /// The current notification mode for this signal.
  final pulumi.Input<List<String>?>? notificationTypes,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Expected value is 'Custom'.
  required final pulumi.Input<String> signalType,
}) {
  /// Typed view of [inputAssets].
  pulumi.Output<Map<String, CustomMonitoringSignalResponseInputAssetsUnion>?>?
  get inputAssetsValue => inputAssets
      ?.toOutput()
      .apply<Map<String, CustomMonitoringSignalResponseInputAssetsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              Map<String, CustomMonitoringSignalResponseInputAssetsUnion>
            >(
              value,
              (items) => pulumi
                  .decodeMap<CustomMonitoringSignalResponseInputAssetsUnion>(
                    items,
                    CustomMonitoringSignalResponseInputAssetsUnion.fromValue,
                  ),
            ),
      );

  /// Typed view of [inputs].
  pulumi.Output<Map<String, CustomMonitoringSignalResponseInputsUnion>?>?
  get inputsValue => inputs
      ?.toOutput()
      .apply<Map<String, CustomMonitoringSignalResponseInputsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              Map<String, CustomMonitoringSignalResponseInputsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeMap<CustomMonitoringSignalResponseInputsUnion>(
                    items,
                    CustomMonitoringSignalResponseInputsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': componentId,
      'inputAssets': ?inputAssets,
      'inputs': ?inputs,
      'metricThresholds':
          pulumi.Input.mapInputValue<
            List<CustomMetricThresholdResponse>,
            List<Map<String, dynamic>>
          >(
            metricThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  CustomMetricThresholdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationTypes': ?notificationTypes,
      'properties': ?properties,
      'signalType': signalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentId: pulumi.decodeInput(map['componentId'], pulumi.decodeString),
      inputAssets: pulumi.decodeOptionalInput(
        map['inputAssets'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      metricThresholds: pulumi.decodeInput(
        map['metricThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomMetricThresholdResponse.fromMap,
        ),
      ),
      notificationTypes: pulumi.decodeOptionalInput(
        map['notificationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      signalType: pulumi.decodeInput(map['signalType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class CustomMonitoringSignalResponseInputAssetsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CustomMonitoringSignalResponseInputAssetsUnion item => item,
    FixedInputDataResponse item =>
      CustomMonitoringSignalResponseInputAssetsUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      CustomMonitoringSignalResponseInputAssetsUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      CustomMonitoringSignalResponseInputAssetsUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      CustomMonitoringSignalResponseInputAssetsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CustomMonitoringSignalResponseInputAssetsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      CustomMonitoringSignalResponseInputAssetsUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      CustomMonitoringSignalResponseInputAssetsUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      CustomMonitoringSignalResponseInputAssetsUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CustomMonitoringSignalResponseInputAssetsUnion discriminator',
    ),
  };
}

final class const CustomMonitoringSignalResponseInputAssetsUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends CustomMonitoringSignalResponseInputAssetsUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const CustomMonitoringSignalResponseInputAssetsUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends CustomMonitoringSignalResponseInputAssetsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalResponseInputAssetsUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends CustomMonitoringSignalResponseInputAssetsUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'jobInputType' wire property.
sealed class CustomMonitoringSignalResponseInputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CustomMonitoringSignalResponseInputsUnion item => item,
    CustomModelJobInputResponse item =>
      CustomMonitoringSignalResponseInputsUnionAsCustomModelJobInputResponse(
        item,
      ),
    LiteralJobInputResponse item =>
      CustomMonitoringSignalResponseInputsUnionAsLiteralJobInputResponse(item),
    MLFlowModelJobInputResponse item =>
      CustomMonitoringSignalResponseInputsUnionAsMLFlowModelJobInputResponse(
        item,
      ),
    MLTableJobInputResponse item =>
      CustomMonitoringSignalResponseInputsUnionAsMLTableJobInputResponse(item),
    TritonModelJobInputResponse item =>
      CustomMonitoringSignalResponseInputsUnionAsTritonModelJobInputResponse(
        item,
      ),
    UriFileJobInputResponse item =>
      CustomMonitoringSignalResponseInputsUnionAsUriFileJobInputResponse(item),
    UriFolderJobInputResponse item =>
      CustomMonitoringSignalResponseInputsUnionAsUriFolderJobInputResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      CustomMonitoringSignalResponseInputsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CustomMonitoringSignalResponseInputsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobInputType']) {
    'custom_model' =>
      CustomMonitoringSignalResponseInputsUnionAsCustomModelJobInputResponse(
        CustomModelJobInputResponse.fromMap(map),
      ),
    'literal' =>
      CustomMonitoringSignalResponseInputsUnionAsLiteralJobInputResponse(
        LiteralJobInputResponse.fromMap(map),
      ),
    'mlflow_model' =>
      CustomMonitoringSignalResponseInputsUnionAsMLFlowModelJobInputResponse(
        MLFlowModelJobInputResponse.fromMap(map),
      ),
    'mltable' =>
      CustomMonitoringSignalResponseInputsUnionAsMLTableJobInputResponse(
        MLTableJobInputResponse.fromMap(map),
      ),
    'triton_model' =>
      CustomMonitoringSignalResponseInputsUnionAsTritonModelJobInputResponse(
        TritonModelJobInputResponse.fromMap(map),
      ),
    'uri_file' =>
      CustomMonitoringSignalResponseInputsUnionAsUriFileJobInputResponse(
        UriFileJobInputResponse.fromMap(map),
      ),
    'uri_folder' =>
      CustomMonitoringSignalResponseInputsUnionAsUriFolderJobInputResponse(
        UriFolderJobInputResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CustomMonitoringSignalResponseInputsUnion discriminator',
    ),
  };
}

final class const CustomMonitoringSignalResponseInputsUnionAsCustomModelJobInputResponse(
  final CustomModelJobInputResponse value,
) extends CustomMonitoringSignalResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalResponseInputsUnionAsLiteralJobInputResponse(
  final LiteralJobInputResponse value,
) extends CustomMonitoringSignalResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'literal', ...value.toMap()};
}

final class const CustomMonitoringSignalResponseInputsUnionAsMLFlowModelJobInputResponse(
  final MLFlowModelJobInputResponse value,
) extends CustomMonitoringSignalResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalResponseInputsUnionAsMLTableJobInputResponse(
  final MLTableJobInputResponse value,
) extends CustomMonitoringSignalResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'mltable', ...value.toMap()};
}

final class const CustomMonitoringSignalResponseInputsUnionAsTritonModelJobInputResponse(
  final TritonModelJobInputResponse value,
) extends CustomMonitoringSignalResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalResponseInputsUnionAsUriFileJobInputResponse(
  final UriFileJobInputResponse value,
) extends CustomMonitoringSignalResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalResponseInputsUnionAsUriFolderJobInputResponse(
  final UriFolderJobInputResponse value,
) extends CustomMonitoringSignalResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_folder',
    ...value.toMap(),
  };
}
