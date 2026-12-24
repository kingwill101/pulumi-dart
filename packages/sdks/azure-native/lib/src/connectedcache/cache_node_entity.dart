// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing Cache Node for ConnectedCache resource
class const CacheNodeEntity({
  /// Customer requested day of week for mcc install of auto update cycle. 0 is default no selection. 1-7 are days of week, 1 is Sunday, 2 is Monday, etc.
  final pulumi.Input<int?>? autoUpdateRequestedDay,

  /// Customer requested time of the day for mcc install of auto update cycle, should be hh:mm
  final pulumi.Input<String?>? autoUpdateRequestedTime,

  /// Customer requested week of month for mcc install of auto update cycle. 0 is default no selection. 1-5 are valid weeks of month, 1 is first week, 2 is second week, etc.
  final pulumi.Input<int?>? autoUpdateRequestedWeek,

  /// Auto Update Ring Type which is stable or beta as new values. slow or fast are legacy from version 2026-06-01.
  final pulumi.Input<dynamic>? autoUpdateRingType,

  /// Cache node resource identifier of the cache node
  final pulumi.Input<String?>? cacheNodeId,

  /// Cache node resource name.
  final pulumi.Input<String?>? cacheNodeName,

  /// Cache node resource comma separated values of Cidrs.
  final pulumi.Input<List<String>?>? cidrCsv,

  /// Cache node resource current Cidr range precedence selection type.
  final pulumi.Input<int?>? cidrSelectionType,

  /// Cache node resource customer resource Asn (autonomous system number)
  final pulumi.Input<int?>? customerAsn,

  /// Cache node resource customer index as string.
  final pulumi.Input<String?>? customerIndex,

  /// Cache node resource customer resource name.
  final pulumi.Input<String?>? customerName,

  /// FQDN(fully qualified domain name) value of the mcc cache node
  final pulumi.Input<String?>? fullyQualifiedDomainName,

  /// Cache node resource Azure fully qualified resource Id.
  final pulumi.Input<String?>? fullyQualifiedResourceId,

  /// Cache node resource Ip address.
  final pulumi.Input<String?>? ipAddress,

  /// Cache node resource flag for indicating if cache node is enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// Cache node resource flag for determining if managed by enterprise as boolean.
  final pulumi.Input<bool?>? isEnterpriseManaged,

  /// Cache node resource maximum allowed egress in Mbps.
  final pulumi.Input<int?>? maxAllowableEgressInMbps,

  /// Cache node resource flag for determining if customer will be migrated.
  final pulumi.Input<bool?>? shouldMigrate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpdateRequestedDay': ?autoUpdateRequestedDay,
      'autoUpdateRequestedTime': ?autoUpdateRequestedTime,
      'autoUpdateRequestedWeek': ?autoUpdateRequestedWeek,
      'autoUpdateRingType': ?autoUpdateRingType,
      'cacheNodeId': ?cacheNodeId,
      'cacheNodeName': ?cacheNodeName,
      'cidrCsv': ?cidrCsv,
      'cidrSelectionType': ?cidrSelectionType,
      'customerAsn': ?customerAsn,
      'customerIndex': ?customerIndex,
      'customerName': ?customerName,
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'fullyQualifiedResourceId': ?fullyQualifiedResourceId,
      'ipAddress': ?ipAddress,
      'isEnabled': ?isEnabled,
      'isEnterpriseManaged': ?isEnterpriseManaged,
      'maxAllowableEgressInMbps': ?maxAllowableEgressInMbps,
      'shouldMigrate': ?shouldMigrate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpdateRequestedDay: pulumi.decodeOptionalInput(
        map['autoUpdateRequestedDay'],
        pulumi.decodeInt,
      ),
      autoUpdateRequestedTime: pulumi.decodeOptionalInput(
        map['autoUpdateRequestedTime'],
        pulumi.decodeString,
      ),
      autoUpdateRequestedWeek: pulumi.decodeOptionalInput(
        map['autoUpdateRequestedWeek'],
        pulumi.decodeInt,
      ),
      autoUpdateRingType: pulumi.decodeOptionalInput(
        map['autoUpdateRingType'],
        (value) => value,
      ),
      cacheNodeId: pulumi.decodeOptionalInput(
        map['cacheNodeId'],
        pulumi.decodeString,
      ),
      cacheNodeName: pulumi.decodeOptionalInput(
        map['cacheNodeName'],
        pulumi.decodeString,
      ),
      cidrCsv: pulumi.decodeOptionalInput(
        map['cidrCsv'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrSelectionType: pulumi.decodeOptionalInput(
        map['cidrSelectionType'],
        pulumi.decodeInt,
      ),
      customerAsn: pulumi.decodeOptionalInput(
        map['customerAsn'],
        pulumi.decodeInt,
      ),
      customerIndex: pulumi.decodeOptionalInput(
        map['customerIndex'],
        pulumi.decodeString,
      ),
      customerName: pulumi.decodeOptionalInput(
        map['customerName'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptionalInput(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      fullyQualifiedResourceId: pulumi.decodeOptionalInput(
        map['fullyQualifiedResourceId'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      isEnterpriseManaged: pulumi.decodeOptionalInput(
        map['isEnterpriseManaged'],
        pulumi.decodeBool,
      ),
      maxAllowableEgressInMbps: pulumi.decodeOptionalInput(
        map['maxAllowableEgressInMbps'],
        pulumi.decodeInt,
      ),
      shouldMigrate: pulumi.decodeOptionalInput(
        map['shouldMigrate'],
        pulumi.decodeBool,
      ),
    );
  }
}
