// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rapidmigrationassessment_v1_collector_args_doc}
/// The set of arguments for Collector.
/// {@endtemplate}
/// {@macro pulumi_rapidmigrationassessment_v1_collector_args_doc}
class const CollectorArgs({
  /// How many days to collect data.
  final pulumi.Input<int?>? collectionDays,

  /// Required. Id of the requesting object.
  required final pulumi.Input<String> collectorId,

  /// User specified description of the Collector.
  final pulumi.Input<String?>? description,

  /// User specified name of the Collector.
  final pulumi.Input<String?>? displayName,

  /// Uri for EULA (End User License Agreement) from customer.
  final pulumi.Input<String?>? eulaUri,

  /// User specified expected asset count.
  final pulumi.Input<String?>? expectedAssetCount,

  /// Labels as key value pairs.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// name of resource.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests.
  final pulumi.Input<String?>? requestId,

  /// Service Account email used to ingest data to this Collector.
  final pulumi.Input<String?>? serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionDays': ?collectionDays,
      'collectorId': collectorId,
      'description': ?description,
      'displayName': ?displayName,
      'eulaUri': ?eulaUri,
      'expectedAssetCount': ?expectedAssetCount,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'requestId': ?requestId,
      'serviceAccount': ?serviceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionDays: pulumi.decodeOptionalInput(
        map['collectionDays'],
        pulumi.decodeInt,
      ),
      collectorId: pulumi.decodeInput(map['collectorId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      eulaUri: pulumi.decodeOptionalInput(map['eulaUri'], pulumi.decodeString),
      expectedAssetCount: pulumi.decodeOptionalInput(
        map['expectedAssetCount'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
