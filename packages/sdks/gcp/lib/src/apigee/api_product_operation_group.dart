// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_product_operation_group_operation_config.dart';

class const ApiProductOperationGroup({
  /// Flag that specifes whether the configuration is for Apigee API proxy or a remote service. Valid values include proxy or remoteservice. Defaults to proxy. Set to proxy when Apigee API proxies are associated with the API product. Set to remoteservice when non-Apigee proxies like Istio-Envoy are associated with the API product.
  /// Possible values are: `proxy`, `remoteservice`.
  final pulumi.Input<String?>? operationConfigType,

  /// Required. List of operation configurations for either Apigee API proxies or other remote services that are associated with this API product.
  /// Structure is documented below.
  final pulumi.Input<List<ApiProductOperationGroupOperationConfig>?>?
  operationConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationConfigType': ?operationConfigType,
      'operationConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiProductOperationGroupOperationConfig>,
            List<Map<String, dynamic>>
          >(
            operationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ApiProductOperationGroupOperationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationConfigType: pulumi.decodeOptionalInput(
        map['operationConfigType'],
        pulumi.decodeString,
      ),
      operationConfigs: pulumi.decodeOptionalInput(
        map['operationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiProductOperationGroupOperationConfig.fromMap,
        ),
      ),
    );
  }
}
