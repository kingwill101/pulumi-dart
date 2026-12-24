// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_os_scan_response.dart';
import 'vsphere_scan_response.dart';

/// Result data returned by getCollector.
class const GetCollectorResult({
  /// Store cloud storage bucket name (which is a guid) created with this Collector.
  final String? bucket,

  /// Client version.
  final String? clientVersion,

  /// How many days to collect data.
  final int? collectionDays,

  /// Create time stamp.
  final String? createTime,

  /// User specified description of the Collector.
  final String? description,

  /// User specified name of the Collector.
  final String? displayName,

  /// Uri for EULA (End User License Agreement) from customer.
  final String? eulaUri,

  /// User specified expected asset count.
  final String? expectedAssetCount,

  /// Reference to MC Source Guest Os Scan.
  final GuestOsScanResponse? guestOsScan,

  /// Labels as key value pairs.
  final Map<String, String>? labels,

  /// name of resource.
  final String? name,

  /// Service Account email used to ingest data to this Collector.
  final String? serviceAccount,

  /// State of the Collector.
  final String? state,

  /// Update time stamp.
  final String? updateTime,

  /// Reference to MC Source vsphere_scan.
  final VSphereScanResponse? vsphereScan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'clientVersion': ?clientVersion,
      'collectionDays': ?collectionDays,
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'eulaUri': ?eulaUri,
      'expectedAssetCount': ?expectedAssetCount,
      'guestOsScan': ?guestOsScan?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'serviceAccount': ?serviceAccount,
      'state': ?state,
      'updateTime': ?updateTime,
      'vsphereScan': ?vsphereScan?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptional(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      collectionDays: pulumi.decodeOptional(
        map['collectionDays'],
        pulumi.decodeInt,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      eulaUri: pulumi.decodeOptional(map['eulaUri'], pulumi.decodeString),
      expectedAssetCount: pulumi.decodeOptional(
        map['expectedAssetCount'],
        pulumi.decodeString,
      ),
      guestOsScan: pulumi.decodeNullableObject(
        map['guestOsScan'],
        GuestOsScanResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vsphereScan: pulumi.decodeNullableObject(
        map['vsphereScan'],
        VSphereScanResponse.fromMap,
      ),
    );
  }
}
