// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_cache_node_properties.dart';
import 'cache_node_entity.dart';

/// Model representing an Mcc cache node connectedCache resource
class const CacheNodeProperty({
  /// Mcc cache node resource additional properties.
  final pulumi.Input<AdditionalCacheNodeProperties?>?
  additionalCacheNodeProperties,

  /// Mcc cache node resource (cache node entity).
  final pulumi.Input<CacheNodeEntity?>? cacheNode,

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
            AdditionalCacheNodeProperties,
            Map<String, dynamic>
          >(additionalCacheNodeProperties, (value) => value.toMap()),
      'cacheNode':
          ?pulumi.Input.mapOptionalInputValue<
            CacheNodeEntity,
            Map<String, dynamic>
          >(cacheNode, (value) => value.toMap()),
      'statusCode': ?statusCode,
      'statusDetails': ?statusDetails,
      'statusText': ?statusText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCacheNodeProperties: pulumi.decodeOptionalObjectInput(
        map['additionalCacheNodeProperties'],
        AdditionalCacheNodeProperties.fromMap,
      ),
      cacheNode: pulumi.decodeOptionalObjectInput(
        map['cacheNode'],
        CacheNodeEntity.fromMap,
      ),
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
