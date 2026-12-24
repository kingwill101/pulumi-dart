import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_metric_threshold.dart';
import 'custom_model_job_input.dart';
import 'fixed_input_data.dart';
import 'literal_job_input.dart';
import 'mlflow_model_job_input.dart';
import 'mltable_job_input.dart';
import 'rolling_input_data.dart';
import 'static_input_data.dart';
import 'triton_model_job_input.dart';
import 'uri_file_job_input.dart';
import 'uri_folder_job_input.dart';

class const CustomMonitoringSignal({
  /// [Required] Reference to the component asset used to calculate the custom metrics.
  required final pulumi.Input<String> componentId,

  /// Monitoring assets to take as input. Key is the component input port name, value is the data asset.
  final pulumi.Input<Map<String, dynamic>?>? inputAssets,

  /// Extra component parameters to take as input. Key is the component literal input port name, value is the parameter value.
  final pulumi.Input<Map<String, dynamic>?>? inputs,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<List<CustomMetricThreshold>> metricThresholds,

  /// The current notification mode for this signal.
  final pulumi.Input<List<dynamic>?>? notificationTypes,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Expected value is 'Custom'.
  required final pulumi.Input<String> signalType,
}) {
  /// Typed view of [inputAssets].
  pulumi.Output<Map<String, CustomMonitoringSignalInputAssetsUnion>?>?
  get inputAssetsValue => inputAssets
      ?.toOutput()
      .apply<Map<String, CustomMonitoringSignalInputAssetsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              Map<String, CustomMonitoringSignalInputAssetsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeMap<CustomMonitoringSignalInputAssetsUnion>(
                    items,
                    CustomMonitoringSignalInputAssetsUnion.fromValue,
                  ),
            ),
      );

  /// Typed view of [inputs].
  pulumi.Output<Map<String, CustomMonitoringSignalInputsUnion>?>?
  get inputsValue =>
      inputs?.toOutput().apply<Map<String, CustomMonitoringSignalInputsUnion>?>(
        (value) => pulumi
            .decodeOptional<Map<String, CustomMonitoringSignalInputsUnion>>(
              value,
              (items) => pulumi.decodeMap<CustomMonitoringSignalInputsUnion>(
                items,
                CustomMonitoringSignalInputsUnion.fromValue,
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
            List<CustomMetricThreshold>,
            List<Map<String, dynamic>>
          >(
            metricThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  CustomMetricThreshold,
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
        (value) =>
            pulumi.decodeObjectList(value, CustomMetricThreshold.fromMap),
      ),
      notificationTypes: pulumi.decodeOptionalInput(
        map['notificationTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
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
sealed class CustomMonitoringSignalInputAssetsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CustomMonitoringSignalInputAssetsUnion item => item,
    FixedInputData item =>
      CustomMonitoringSignalInputAssetsUnionAsFixedInputData(item),
    RollingInputData item =>
      CustomMonitoringSignalInputAssetsUnionAsRollingInputData(item),
    StaticInputData item =>
      CustomMonitoringSignalInputAssetsUnionAsStaticInputData(item),
    Map map => pulumi.decodeObject(
      map,
      CustomMonitoringSignalInputAssetsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CustomMonitoringSignalInputAssetsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' => CustomMonitoringSignalInputAssetsUnionAsFixedInputData(
      FixedInputData.fromMap(map),
    ),
    'Rolling' => CustomMonitoringSignalInputAssetsUnionAsRollingInputData(
      RollingInputData.fromMap(map),
    ),
    'Static' => CustomMonitoringSignalInputAssetsUnionAsStaticInputData(
      StaticInputData.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown CustomMonitoringSignalInputAssetsUnion discriminator',
    ),
  };
}

final class const CustomMonitoringSignalInputAssetsUnionAsFixedInputData(
  final FixedInputData value,
) extends CustomMonitoringSignalInputAssetsUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const CustomMonitoringSignalInputAssetsUnionAsRollingInputData(
  final RollingInputData value,
) extends CustomMonitoringSignalInputAssetsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalInputAssetsUnionAsStaticInputData(
  final StaticInputData value,
) extends CustomMonitoringSignalInputAssetsUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'jobInputType' wire property.
sealed class CustomMonitoringSignalInputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CustomMonitoringSignalInputsUnion item => item,
    CustomModelJobInput item =>
      CustomMonitoringSignalInputsUnionAsCustomModelJobInput(item),
    LiteralJobInput item => CustomMonitoringSignalInputsUnionAsLiteralJobInput(
      item,
    ),
    MLFlowModelJobInput item =>
      CustomMonitoringSignalInputsUnionAsMLFlowModelJobInput(item),
    MLTableJobInput item => CustomMonitoringSignalInputsUnionAsMLTableJobInput(
      item,
    ),
    TritonModelJobInput item =>
      CustomMonitoringSignalInputsUnionAsTritonModelJobInput(item),
    UriFileJobInput item => CustomMonitoringSignalInputsUnionAsUriFileJobInput(
      item,
    ),
    UriFolderJobInput item =>
      CustomMonitoringSignalInputsUnionAsUriFolderJobInput(item),
    Map map => pulumi.decodeObject(
      map,
      CustomMonitoringSignalInputsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CustomMonitoringSignalInputsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobInputType']) {
    'custom_model' => CustomMonitoringSignalInputsUnionAsCustomModelJobInput(
      CustomModelJobInput.fromMap(map),
    ),
    'literal' => CustomMonitoringSignalInputsUnionAsLiteralJobInput(
      LiteralJobInput.fromMap(map),
    ),
    'mlflow_model' => CustomMonitoringSignalInputsUnionAsMLFlowModelJobInput(
      MLFlowModelJobInput.fromMap(map),
    ),
    'mltable' => CustomMonitoringSignalInputsUnionAsMLTableJobInput(
      MLTableJobInput.fromMap(map),
    ),
    'triton_model' => CustomMonitoringSignalInputsUnionAsTritonModelJobInput(
      TritonModelJobInput.fromMap(map),
    ),
    'uri_file' => CustomMonitoringSignalInputsUnionAsUriFileJobInput(
      UriFileJobInput.fromMap(map),
    ),
    'uri_folder' => CustomMonitoringSignalInputsUnionAsUriFolderJobInput(
      UriFolderJobInput.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown CustomMonitoringSignalInputsUnion discriminator',
    ),
  };
}

final class const CustomMonitoringSignalInputsUnionAsCustomModelJobInput(
  final CustomModelJobInput value,
) extends CustomMonitoringSignalInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalInputsUnionAsLiteralJobInput(
  final LiteralJobInput value,
) extends CustomMonitoringSignalInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'literal', ...value.toMap()};
}

final class const CustomMonitoringSignalInputsUnionAsMLFlowModelJobInput(
  final MLFlowModelJobInput value,
) extends CustomMonitoringSignalInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalInputsUnionAsMLTableJobInput(
  final MLTableJobInput value,
) extends CustomMonitoringSignalInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'mltable', ...value.toMap()};
}

final class const CustomMonitoringSignalInputsUnionAsTritonModelJobInput(
  final TritonModelJobInput value,
) extends CustomMonitoringSignalInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalInputsUnionAsUriFileJobInput(
  final UriFileJobInput value,
) extends CustomMonitoringSignalInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const CustomMonitoringSignalInputsUnionAsUriFolderJobInput(
  final UriFolderJobInput value,
) extends CustomMonitoringSignalInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_folder',
    ...value.toMap(),
  };
}
