// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_model_deprecation_properties_response.dart';
import 'endpoint_model_sku_properties_response.dart';
import 'system_data_response.dart';

/// Endpoint Model properties.
class const EndpointModelPropertiesResponse({
  /// The capabilities.
  final pulumi.Input<Map<String, String>?>? capabilities,
  final pulumi.Input<EndpointModelDeprecationPropertiesResponse?>? deprecation,

  /// The capabilities for finetune models.
  final pulumi.Input<Map<String, String>?>? finetuneCapabilities,

  /// Deployment model format.
  final pulumi.Input<String?>? format,

  /// If the model is default version.
  final pulumi.Input<bool?>? isDefaultVersion,

  /// Model lifecycle status.
  final pulumi.Input<String?>? lifecycleStatus,

  /// The max capacity.
  final pulumi.Input<int?>? maxCapacity,

  /// Deployment model name.
  final pulumi.Input<String?>? name,

  /// The list of Model Sku.
  final pulumi.Input<List<EndpointModelSkuPropertiesResponse>?>? skus,

  /// Metadata pertaining to creation and last modification of the resource.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Optional. Deployment model version. If version is not specified, a default version will be assigned. The default version is different for different models and might change when there is new version available for a model. Default version for a model could be found from list models API.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': ?capabilities,
      'deprecation':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointModelDeprecationPropertiesResponse,
            Map<String, dynamic>
          >(deprecation, (value) => value.toMap()),
      'finetuneCapabilities': ?finetuneCapabilities,
      'format': ?format,
      'isDefaultVersion': ?isDefaultVersion,
      'lifecycleStatus': ?lifecycleStatus,
      'maxCapacity': ?maxCapacity,
      'name': ?name,
      'skus':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointModelSkuPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            skus,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointModelSkuPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deprecation: pulumi.decodeOptionalObjectInput(
        map['deprecation'],
        EndpointModelDeprecationPropertiesResponse.fromMap,
      ),
      finetuneCapabilities: pulumi.decodeOptionalInput(
        map['finetuneCapabilities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      isDefaultVersion: pulumi.decodeOptionalInput(
        map['isDefaultVersion'],
        pulumi.decodeBool,
      ),
      lifecycleStatus: pulumi.decodeOptionalInput(
        map['lifecycleStatus'],
        pulumi.decodeString,
      ),
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      skus: pulumi.decodeOptionalInput(
        map['skus'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointModelSkuPropertiesResponse.fromMap,
        ),
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
