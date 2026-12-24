// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rosetta_net_pip_activity_settings_response.dart';
import 'rosetta_net_pip_role_settings_response.dart';

/// Result data returned by getRosettaNetProcessConfiguration.
class const GetRosettaNetProcessConfigurationResult({
  /// The RosettaNet process configuration activity settings.
  final RosettaNetPipActivitySettingsResponse? activitySettings,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The changed time.
  final String? changedTime,

  /// The created time.
  final String? createdTime,

  /// The integration account RosettaNet ProcessConfiguration properties.
  final String? description,

  /// The resource id.
  final String? id,

  /// The RosettaNet initiator role settings.
  final RosettaNetPipRoleSettingsResponse? initiatorRoleSettings,

  /// The resource location.
  final String? location,

  /// The metadata.
  final Map<String, String>? metadata,

  /// Gets the resource name.
  final String? name,

  /// The integration account RosettaNet process code.
  final String? processCode,

  /// The integration account RosettaNet process name.
  final String? processName,

  /// The integration account RosettaNet process version.
  final String? processVersion,

  /// The RosettaNet responder role settings.
  final RosettaNetPipRoleSettingsResponse? responderRoleSettings,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activitySettings': ?activitySettings?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'changedTime': ?changedTime,
      'createdTime': ?createdTime,
      'description': ?description,
      'id': ?id,
      'initiatorRoleSettings': ?initiatorRoleSettings?.toMap(),
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'processCode': ?processCode,
      'processName': ?processName,
      'processVersion': ?processVersion,
      'responderRoleSettings': ?responderRoleSettings?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activitySettings: pulumi.decodeNullableObject(
        map['activitySettings'],
        RosettaNetPipActivitySettingsResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      changedTime: pulumi.decodeOptional(
        map['changedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      initiatorRoleSettings: pulumi.decodeNullableObject(
        map['initiatorRoleSettings'],
        RosettaNetPipRoleSettingsResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      processCode: pulumi.decodeOptional(
        map['processCode'],
        pulumi.decodeString,
      ),
      processName: pulumi.decodeOptional(
        map['processName'],
        pulumi.decodeString,
      ),
      processVersion: pulumi.decodeOptional(
        map['processVersion'],
        pulumi.decodeString,
      ),
      responderRoleSettings: pulumi.decodeNullableObject(
        map['responderRoleSettings'],
        RosettaNetPipRoleSettingsResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
