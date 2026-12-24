// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_records_resource_record_set_alias_target.dart';
import 'get_records_resource_record_set_cidr_routing_config.dart';
import 'get_records_resource_record_set_geolocation.dart';
import 'get_records_resource_record_set_geoproximity_location.dart';
import 'get_records_resource_record_set_resource_record.dart';

class const GetRecordsResourceRecordSet({
  /// Information about the AWS resource traffic is routed to.
  required final pulumi.Input<GetRecordsResourceRecordSetAliasTarget>
  aliasTarget,

  /// Information about the CIDR location traffic is routed to.
  required final pulumi.Input<GetRecordsResourceRecordSetCidrRoutingConfig>
  cidrRoutingConfig,

  /// `PRIMARY` or `SECONDARY`.
  required final pulumi.Input<String> failover,

  /// Information about how Amazon Route 53 responds to DNS queries based on the geographic origin of the query.
  required final pulumi.Input<GetRecordsResourceRecordSetGeolocation>
  geolocation,

  /// Information about how Amazon Route 53 responds to DNS queries based on the geographic origin of the query.
  required final pulumi.Input<GetRecordsResourceRecordSetGeoproximityLocation>
  geoproximityLocation,

  /// ID of any applicable health check.
  required final pulumi.Input<String> healthCheckId,

  /// Traffic is routed approximately randomly to multiple resources.
  required final pulumi.Input<bool> multiValueAnswer,

  /// The name of the record.
  required final pulumi.Input<String> name,

  /// The Amazon EC2 Region of the resource that this resource record set refers to.
  required final pulumi.Input<String> region,

  /// The resource records.
  required final pulumi.Input<List<GetRecordsResourceRecordSetResourceRecord>>
  resourceRecords,

  /// An identifier that differentiates among multiple resource record sets that have the same combination of name and type.
  required final pulumi.Input<String> setIdentifier,

  /// The ID of any traffic policy instance that Route 53 created this resource record set for.
  required final pulumi.Input<String> trafficPolicyInstanceId,

  /// The resource record cache time to live (TTL), in seconds.
  required final pulumi.Input<int> ttl,

  /// The DNS record type.
  required final pulumi.Input<String> type,

  /// Among resource record sets that have the same combination of DNS name and type, a value that determines the proportion of DNS queries that Amazon Route 53 responds to using the current resource record set.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasTarget':
          pulumi.Input.mapInputValue<
            GetRecordsResourceRecordSetAliasTarget,
            Map<String, dynamic>
          >(aliasTarget, (value) => value.toMap()),
      'cidrRoutingConfig':
          pulumi.Input.mapInputValue<
            GetRecordsResourceRecordSetCidrRoutingConfig,
            Map<String, dynamic>
          >(cidrRoutingConfig, (value) => value.toMap()),
      'failover': failover,
      'geolocation':
          pulumi.Input.mapInputValue<
            GetRecordsResourceRecordSetGeolocation,
            Map<String, dynamic>
          >(geolocation, (value) => value.toMap()),
      'geoproximityLocation':
          pulumi.Input.mapInputValue<
            GetRecordsResourceRecordSetGeoproximityLocation,
            Map<String, dynamic>
          >(geoproximityLocation, (value) => value.toMap()),
      'healthCheckId': healthCheckId,
      'multiValueAnswer': multiValueAnswer,
      'name': name,
      'region': region,
      'resourceRecords':
          pulumi.Input.mapInputValue<
            List<GetRecordsResourceRecordSetResourceRecord>,
            List<Map<String, dynamic>>
          >(
            resourceRecords,
            (value) =>
                pulumi.Input.encodeList<
                  GetRecordsResourceRecordSetResourceRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'setIdentifier': setIdentifier,
      'trafficPolicyInstanceId': trafficPolicyInstanceId,
      'ttl': ttl,
      'type': type,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasTarget: pulumi.decodeObjectInput(
        map['aliasTarget'],
        GetRecordsResourceRecordSetAliasTarget.fromMap,
      ),
      cidrRoutingConfig: pulumi.decodeObjectInput(
        map['cidrRoutingConfig'],
        GetRecordsResourceRecordSetCidrRoutingConfig.fromMap,
      ),
      failover: pulumi.decodeInput(map['failover'], pulumi.decodeString),
      geolocation: pulumi.decodeObjectInput(
        map['geolocation'],
        GetRecordsResourceRecordSetGeolocation.fromMap,
      ),
      geoproximityLocation: pulumi.decodeObjectInput(
        map['geoproximityLocation'],
        GetRecordsResourceRecordSetGeoproximityLocation.fromMap,
      ),
      healthCheckId: pulumi.decodeInput(
        map['healthCheckId'],
        pulumi.decodeString,
      ),
      multiValueAnswer: pulumi.decodeInput(
        map['multiValueAnswer'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resourceRecords: pulumi.decodeInput(
        map['resourceRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRecordsResourceRecordSetResourceRecord.fromMap,
        ),
      ),
      setIdentifier: pulumi.decodeInput(
        map['setIdentifier'],
        pulumi.decodeString,
      ),
      trafficPolicyInstanceId: pulumi.decodeInput(
        map['trafficPolicyInstanceId'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
