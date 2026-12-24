// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_model_sku_capacity_properties_response.dart';
import 'endpoint_model_sku_rate_limit_properties_response.dart';

class const EndpointModelSkuPropertiesResponse({
  final pulumi.Input<EndpointModelSkuCapacityPropertiesResponse?>? capacity,

  /// The list of ARM id for the connection support this SKU.
  final pulumi.Input<List<String>?>? connectionIds,

  /// The datetime of deprecation of the model SKU.
  final pulumi.Input<String?>? deprecationDate,

  /// The name of the model SKU.
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<EndpointModelSkuRateLimitPropertiesResponse>?>?
  rateLimits,

  /// The usage name of the model SKU.
  final pulumi.Input<String?>? usageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointModelSkuCapacityPropertiesResponse,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'connectionIds': ?connectionIds,
      'deprecationDate': ?deprecationDate,
      'name': ?name,
      'rateLimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointModelSkuRateLimitPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            rateLimits,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointModelSkuRateLimitPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageName': ?usageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        EndpointModelSkuCapacityPropertiesResponse.fromMap,
      ),
      connectionIds: pulumi.decodeOptionalInput(
        map['connectionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deprecationDate: pulumi.decodeOptionalInput(
        map['deprecationDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rateLimits: pulumi.decodeOptionalInput(
        map['rateLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointModelSkuRateLimitPropertiesResponse.fromMap,
        ),
      ),
      usageName: pulumi.decodeOptionalInput(
        map['usageName'],
        pulumi.decodeString,
      ),
    );
  }
}
