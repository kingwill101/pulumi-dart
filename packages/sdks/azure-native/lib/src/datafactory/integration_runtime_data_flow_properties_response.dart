// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_data_flow_properties_custom_properties_item_response.dart';

/// Data flow properties for managed integration runtime.
class const IntegrationRuntimeDataFlowPropertiesResponse({
  /// Cluster will not be recycled and it will be used in next data flow activity run until TTL (time to live) is reached if this is set as false. Default is true.
  final pulumi.Input<bool?>? cleanup,

  /// Compute type of the cluster which will execute data flow job.
  final pulumi.Input<String?>? computeType,

  /// Core count of the cluster which will execute data flow job. Supported values are: 8, 16, 32, 48, 80, 144 and 272.
  final pulumi.Input<int?>? coreCount,

  /// Custom properties are used to tune the data flow runtime performance.
  final pulumi.Input<
    List<IntegrationRuntimeDataFlowPropertiesCustomPropertiesItemResponse>?
  >?
  customProperties,

  /// Time to live (in minutes) setting of the cluster which will execute data flow job.
  final pulumi.Input<int?>? timeToLive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanup': ?cleanup,
      'computeType': ?computeType,
      'coreCount': ?coreCount,
      'customProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              IntegrationRuntimeDataFlowPropertiesCustomPropertiesItemResponse
            >,
            List<Map<String, dynamic>>
          >(
            customProperties,
            (value) =>
                pulumi.Input.encodeList<
                  IntegrationRuntimeDataFlowPropertiesCustomPropertiesItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeToLive': ?timeToLive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanup: pulumi.decodeOptionalInput(map['cleanup'], pulumi.decodeBool),
      computeType: pulumi.decodeOptionalInput(
        map['computeType'],
        pulumi.decodeString,
      ),
      coreCount: pulumi.decodeOptionalInput(map['coreCount'], pulumi.decodeInt),
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationRuntimeDataFlowPropertiesCustomPropertiesItemResponse
              .fromMap,
        ),
      ),
      timeToLive: pulumi.decodeOptionalInput(
        map['timeToLive'],
        pulumi.decodeInt,
      ),
    );
  }
}
