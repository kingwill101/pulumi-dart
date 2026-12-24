// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_directory_connect_setting.dart';
import 'get_directory_radius_setting.dart';
import 'get_directory_vpc_setting.dart';

/// Result data returned by getDirectory.
class const GetDirectoryResult({
  /// Access URL for the directory/connector, such as http://alias.awsapps.com.
  final String? accessUrl,

  /// Alias for the directory/connector, such as `d-991708b282.awsapps.com`.
  final String? alias,
  final List<GetDirectoryConnectSetting>? connectSettings,

  /// Textual description for the directory/connector.
  final String? description,
  final String? directoryId,

  /// List of IP addresses of the DNS servers for the directory/connector.
  final List<String>? dnsIpAddresses,

  /// (for `MicrosoftAD`) Microsoft AD edition (`Standard` or `Enterprise`).
  final String? edition,

  /// Directory/connector single-sign on status.
  final bool? enableSso,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Fully qualified name for the directory/connector.
  final String? name,
  final List<GetDirectoryRadiusSetting>? radiusSettings,
  final String? region,

  /// ID of the security group created by the directory/connector.
  final String? securityGroupId,

  /// Short name of the directory/connector, such as `CORP`.
  final String? shortName,

  /// (for `SimpleAD` and `ADConnector`) Size of the directory/connector (`Small` or `Large`).
  final String? size,

  /// A map of tags assigned to the directory/connector.
  final Map<String, String>? tags,

  /// Directory type (`SimpleAD`, `ADConnector` or `MicrosoftAD`).
  final String? type,
  final List<GetDirectoryVpcSetting>? vpcSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessUrl': ?accessUrl,
      'alias': ?alias,
      'connectSettings': ?switch (connectSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectoryConnectSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'directoryId': ?directoryId,
      'dnsIpAddresses': ?dnsIpAddresses,
      'edition': ?edition,
      'enableSso': ?enableSso,
      'id': ?id,
      'name': ?name,
      'radiusSettings': ?switch (radiusSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectoryRadiusSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'securityGroupId': ?securityGroupId,
      'shortName': ?shortName,
      'size': ?size,
      'tags': ?tags,
      'type': ?type,
      'vpcSettings': ?switch (vpcSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDirectoryVpcSetting, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessUrl: pulumi.decodeOptional(map['accessUrl'], pulumi.decodeString),
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      connectSettings: pulumi.decodeOptional(
        map['connectSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetDirectoryConnectSetting.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptional(
        map['directoryId'],
        pulumi.decodeString,
      ),
      dnsIpAddresses: pulumi.decodeOptional(
        map['dnsIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      edition: pulumi.decodeOptional(map['edition'], pulumi.decodeString),
      enableSso: pulumi.decodeOptional(map['enableSso'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      radiusSettings: pulumi.decodeOptional(
        map['radiusSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetDirectoryRadiusSetting.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptional(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      shortName: pulumi.decodeOptional(map['shortName'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vpcSettings: pulumi.decodeOptional(
        map['vpcSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetDirectoryVpcSetting.fromMap),
      ),
    );
  }
}
