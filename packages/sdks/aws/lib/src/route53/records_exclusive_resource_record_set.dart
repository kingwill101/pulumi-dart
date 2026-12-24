// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'records_exclusive_resource_record_set_alias_target.dart';
import 'records_exclusive_resource_record_set_cidr_routing_config.dart';
import 'records_exclusive_resource_record_set_geolocation.dart';
import 'records_exclusive_resource_record_set_geoproximity_location.dart';
import 'records_exclusive_resource_record_set_resource_record.dart';

class const RecordsExclusiveResourceRecordSet({
  /// Alias target block.
  /// See `aliasTarget` below.
  final pulumi.Input<RecordsExclusiveResourceRecordSetAliasTarget?>?
  aliasTarget,
  final pulumi.Input<RecordsExclusiveResourceRecordSetCidrRoutingConfig?>?
  cidrRoutingConfig,

  /// Type of failover resource record.
  /// Valid values are `PRIMARY` and `SECONDARY`.
  /// See the [AWS documentation on DNS failover](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover.html) for additional details.
  final pulumi.Input<String?>? failover,

  /// Geolocation block to control how Amazon Route 53 responds to DNS queries based on the geographic origin of the query.
  /// See `geolocation` below.
  final pulumi.Input<RecordsExclusiveResourceRecordSetGeolocation?>?
  geolocation,

  /// Geoproximity location block.
  /// See `geoproximityLocation` below.
  final pulumi.Input<RecordsExclusiveResourceRecordSetGeoproximityLocation?>?
  geoproximityLocation,

  /// Health check the record should be associated with.
  final pulumi.Input<String?>? healthCheckId,

  /// Set to `true` to indicate this record is a multivalue answer record and traffic should be routed approximately randomly to multiple resources.
  final pulumi.Input<bool?>? multiValueAnswer,

  /// Name of the record.
  required final pulumi.Input<String> name,

  /// AWS region of the resource this record set refers to.
  /// Must be a valid AWS region name.
  /// See the [AWS documentation](http://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy.html#routing-policy-latency) on latency based routing for additional details.
  final pulumi.Input<String?>? region,

  /// Information about the resource records to act upon.
  /// See `resourceRecords` below.
  final pulumi.Input<List<RecordsExclusiveResourceRecordSetResourceRecord>?>?
  resourceRecords,

  /// An identifier that differentiates among multiple resource record sets that have the same combination of name and type.
  /// Required if using `cidrRoutingConfig`, `failover`, `geolocation`,`geoproximityLocation`, `multiValueAnswer`, `region`, or `weight`.
  final pulumi.Input<String?>? setIdentifier,

  /// ID of the traffic policy instance that Route 53 created this resource record set for.
  /// To delete the resource record set that is associated with a traffic policy instance, use the `DeleteTrafficPolicyInstance` API.
  /// Route 53 will delete the resource record set automatically.
  /// If the resource record set is deleted via `ChangeResourceRecordSets` (the API underpinning this Terraform resource), Route 53 doesn't automatically delete the traffic policy instance, and you'll continue to be charged for it.
  final pulumi.Input<String?>? trafficPolicyInstanceId,

  /// Resource record cache time to live (TTL), in seconds.
  final pulumi.Input<int?>? ttl,

  /// Record type.
  /// Valid values are `A`, `AAAA`, `CAA`, `CNAME`, `DS`, `MX`, `NAPTR`, `NS`, `PTR`, `SOA`, `SPF`, `SRV`, `TXT`, `TLSA`, `SSHFP`, `SVCB`, and `HTTPS`.
  ///
  /// The following arguments are optional:
  ///
  /// &gt; Exactly one of `resourceRecords` or `aliasTarget` must be specified.
  final pulumi.Input<String?>? type,

  /// Among resource record sets that have the same combination of DNS name and type, a value that determines the proportion of DNS queries that Amazon Route 53 responds to using the current resource record set.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasTarget':
          ?pulumi.Input.mapOptionalInputValue<
            RecordsExclusiveResourceRecordSetAliasTarget,
            Map<String, dynamic>
          >(aliasTarget, (value) => value.toMap()),
      'cidrRoutingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RecordsExclusiveResourceRecordSetCidrRoutingConfig,
            Map<String, dynamic>
          >(cidrRoutingConfig, (value) => value.toMap()),
      'failover': ?failover,
      'geolocation':
          ?pulumi.Input.mapOptionalInputValue<
            RecordsExclusiveResourceRecordSetGeolocation,
            Map<String, dynamic>
          >(geolocation, (value) => value.toMap()),
      'geoproximityLocation':
          ?pulumi.Input.mapOptionalInputValue<
            RecordsExclusiveResourceRecordSetGeoproximityLocation,
            Map<String, dynamic>
          >(geoproximityLocation, (value) => value.toMap()),
      'healthCheckId': ?healthCheckId,
      'multiValueAnswer': ?multiValueAnswer,
      'name': name,
      'region': ?region,
      'resourceRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecordsExclusiveResourceRecordSetResourceRecord>,
            List<Map<String, dynamic>>
          >(
            resourceRecords,
            (value) =>
                pulumi.Input.encodeList<
                  RecordsExclusiveResourceRecordSetResourceRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'setIdentifier': ?setIdentifier,
      'trafficPolicyInstanceId': ?trafficPolicyInstanceId,
      'ttl': ?ttl,
      'type': ?type,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasTarget: pulumi.decodeOptionalObjectInput(
        map['aliasTarget'],
        RecordsExclusiveResourceRecordSetAliasTarget.fromMap,
      ),
      cidrRoutingConfig: pulumi.decodeOptionalObjectInput(
        map['cidrRoutingConfig'],
        RecordsExclusiveResourceRecordSetCidrRoutingConfig.fromMap,
      ),
      failover: pulumi.decodeOptionalInput(
        map['failover'],
        pulumi.decodeString,
      ),
      geolocation: pulumi.decodeOptionalObjectInput(
        map['geolocation'],
        RecordsExclusiveResourceRecordSetGeolocation.fromMap,
      ),
      geoproximityLocation: pulumi.decodeOptionalObjectInput(
        map['geoproximityLocation'],
        RecordsExclusiveResourceRecordSetGeoproximityLocation.fromMap,
      ),
      healthCheckId: pulumi.decodeOptionalInput(
        map['healthCheckId'],
        pulumi.decodeString,
      ),
      multiValueAnswer: pulumi.decodeOptionalInput(
        map['multiValueAnswer'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceRecords: pulumi.decodeOptionalInput(
        map['resourceRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          RecordsExclusiveResourceRecordSetResourceRecord.fromMap,
        ),
      ),
      setIdentifier: pulumi.decodeOptionalInput(
        map['setIdentifier'],
        pulumi.decodeString,
      ),
      trafficPolicyInstanceId: pulumi.decodeOptionalInput(
        map['trafficPolicyInstanceId'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
