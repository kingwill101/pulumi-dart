// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_groups_information_response.dart';
import 'detector_response.dart';
import 'throttling_information_response.dart';

/// Result data returned by getSmartDetectorAlertRule.
class GetSmartDetectorAlertRuleResult {
  /// The alert rule actions.
  final ActionGroupsInformationResponse? actionGroups;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The alert rule description.
  final String? description;

  /// The alert rule's detector.
  final DetectorResponse? detector;

  /// The alert rule frequency in ISO8601 format. The time granularity must be in minutes and minimum value is 1 minute, depending on the detector.
  final String? frequency;

  /// The resource ID.
  final String? id;

  /// The resource location.
  final String? location;

  /// The resource name.
  final String? name;

  /// The alert rule resources scope.
  final List<String>? scope;

  /// The alert rule severity.
  final String? severity;

  /// The alert rule state.
  final String? state;

  /// The resource tags.
  final Map<String, String>? tags;

  /// The alert rule throttling information.
  final ThrottlingInformationResponse? throttling;

  /// The resource type.
  final String? type;

  /// Creates a new [GetSmartDetectorAlertRuleResult].
  /// [actionGroups] The alert rule actions.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [description] The alert rule description.
  /// [detector] The alert rule's detector.
  /// [frequency] The alert rule frequency in ISO8601 format. The time granularity must be in minutes and minimum value is 1 minute, depending on the detector.
  /// [id] The resource ID.
  /// [location] The resource location.
  /// [name] The resource name.
  /// [scope] The alert rule resources scope.
  /// [severity] The alert rule severity.
  /// [state] The alert rule state.
  /// [tags] The resource tags.
  /// [throttling] The alert rule throttling information.
  /// [type] The resource type.
  new({
    this.actionGroups,
    this.azureApiVersion,
    this.description,
    this.detector,
    this.frequency,
    this.id,
    String? location,
    this.name,
    this.scope,
    this.severity,
    this.state,
    this.tags,
    this.throttling,
    this.type,
  }) : location = location ?? 'global';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroups': ?actionGroups?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'detector': ?detector?.toMap(),
      'frequency': ?frequency,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'scope': ?scope,
      'severity': ?severity,
      'state': ?state,
      'tags': ?tags,
      'throttling': ?throttling?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroups: pulumi.decodeNullableObject(
        map['actionGroups'],
        ActionGroupsInformationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      detector: pulumi.decodeNullableObject(
        map['detector'],
        DetectorResponse.fromMap,
      ),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scope: pulumi.decodeOptional(
        map['scope'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throttling: pulumi.decodeNullableObject(
        map['throttling'],
        ThrottlingInformationResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
