// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSfdcInstance.
class const GetSfdcInstanceResult({
  /// A list of AuthConfigs that can be tried to open the channel to SFDC
  final List<String>? authConfigId,

  /// Time when the instance is created
  final String? createTime,

  /// Time when the instance was deleted. Empty if not deleted.
  final String? deleteTime,

  /// A description of the sfdc instance.
  final String? description,

  /// User selected unique name/alias to easily reference an instance.
  final String? displayName,

  /// Resource name of the SFDC instance projects/{project}/locations/{location}/sfdcInstances/{sfdcInstance}.
  final String? name,

  /// URL used for API calls after authentication (the login authority is configured within the referenced AuthConfig).
  final String? serviceAuthority,

  /// The SFDC Org Id. This is defined in salesforce.
  final String? sfdcOrgId,

  /// Time when the instance was last updated
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfigId': ?authConfigId,
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'serviceAuthority': ?serviceAuthority,
      'sfdcOrgId': ?sfdcOrgId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfigId: pulumi.decodeOptional(
        map['authConfigId'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceAuthority: pulumi.decodeOptional(
        map['serviceAuthority'],
        pulumi.decodeString,
      ),
      sfdcOrgId: pulumi.decodeOptional(map['sfdcOrgId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
