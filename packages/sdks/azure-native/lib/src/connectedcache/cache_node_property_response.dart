// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_cache_node_properties_response.dart';
import 'cache_node_entity_response.dart';
import 'error_detail_response.dart';

/// Model representing an Mcc cache node connectedCache resource
class const CacheNodePropertyResponse({
  /// Mcc cache node resource additional properties.
  final pulumi.Input<AdditionalCacheNodePropertiesResponse?>?
  additionalCacheNodeProperties,

  /// Mcc cache node resource (cache node entity).
  final pulumi.Input<CacheNodeEntityResponse?>? cacheNode,

  /// Mcc response error details.
  final pulumi.Input<ErrorDetailResponse?>? error,

  /// The provisioned state of the resource
  required final pulumi.Input<String> provisioningState,

  /// HTTP error status code.
  required final pulumi.Input<String> status,

  /// Mcc response status code.
  final pulumi.Input<String?>? statusCode,

  /// Mcc response status details for retrieving response inner details.
  final pulumi.Input<String?>? statusDetails,

  /// Mcc response status text as string for retrieving status details.
  final pulumi.Input<String?>? statusText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCacheNodeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalCacheNodePropertiesResponse,
            Map<String, dynamic>
          >(additionalCacheNodeProperties, (value) => value.toMap()),
      'cacheNode':
          ?pulumi.Input.mapOptionalInputValue<
            CacheNodeEntityResponse,
            Map<String, dynamic>
          >(cacheNode, (value) => value.toMap()),
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'status': status,
      'statusCode': ?statusCode,
      'statusDetails': ?statusDetails,
      'statusText': ?statusText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCacheNodeProperties: pulumi.decodeOptionalObjectInput(
        map['additionalCacheNodeProperties'],
        AdditionalCacheNodePropertiesResponse.fromMap,
      ),
      cacheNode: pulumi.decodeOptionalObjectInput(
        map['cacheNode'],
        CacheNodeEntityResponse.fromMap,
      ),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
      statusDetails: pulumi.decodeOptionalInput(
        map['statusDetails'],
        pulumi.decodeString,
      ),
      statusText: pulumi.decodeOptionalInput(
        map['statusText'],
        pulumi.decodeString,
      ),
    );
  }
}
