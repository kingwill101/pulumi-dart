// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_connect_settings.dart';
import 'directory_vpc_settings.dart';

/// Input properties used for looking up and filtering Directory resources.
class const DirectoryState({
  /// The access URL for the directory, such as `http://alias.awsapps.com`.
  final pulumi.Input<String?>? accessUrl,

  /// The alias for the directory (must be unique amongst all aliases in AWS). Required for `enableSso`.
  final pulumi.Input<String?>? alias,

  /// Connector related information about the directory. Fields documented below.
  final pulumi.Input<DirectoryConnectSettings?>? connectSettings,

  /// A textual description for the directory.
  final pulumi.Input<String?>? description,

  /// The number of domain controllers desired in the directory. Minimum value of `2`. Scaling of domain controllers is only supported for `MicrosoftAD` directories.
  final pulumi.Input<int?>? desiredNumberOfDomainControllers,

  /// A list of IP addresses of the DNS servers for the directory or connector.
  final pulumi.Input<List<String>?>? dnsIpAddresses,

  /// The MicrosoftAD edition (`Standard` or `Enterprise`). Defaults to `Enterprise`.
  final pulumi.Input<String?>? edition,

  /// Enables access to directory data via the Directory Service Data API for the specified directory. For more information, see [Directory Service Data API Reference](https://docs.aws.amazon.com/directoryservicedata/latest/DirectoryServiceDataAPIReference/Welcome.html).
  final pulumi.Input<bool?>? enableDirectoryDataAccess,

  /// Whether to enable single-sign on for the directory. Requires `alias`. Defaults to `false`.
  final pulumi.Input<bool?>? enableSso,

  /// The fully qualified name for the directory, such as `corp.example.com`
  final pulumi.Input<String?>? name,

  /// The password for the directory administrator or connector user.
  final pulumi.Input<String?>? password,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the security group created by the directory.
  final pulumi.Input<String?>? securityGroupId,

  /// The short name of the directory, such as `CORP`.
  final pulumi.Input<String?>? shortName,

  /// (For `SimpleAD` and `ADConnector` types) The size of the directory (`Small` or `Large` are accepted values). `Large` by default.
  final pulumi.Input<String?>? size,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The directory type (`SimpleAD`, `ADConnector` or `MicrosoftAD` are accepted values). Defaults to `SimpleAD`.
  final pulumi.Input<String?>? type,

  /// VPC related information about the directory. Fields documented below.
  final pulumi.Input<DirectoryVpcSettings?>? vpcSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessUrl': ?accessUrl,
      'alias': ?alias,
      'connectSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryConnectSettings,
            Map<String, dynamic>
          >(connectSettings, (value) => value.toMap()),
      'description': ?description,
      'desiredNumberOfDomainControllers': ?desiredNumberOfDomainControllers,
      'dnsIpAddresses': ?dnsIpAddresses,
      'edition': ?edition,
      'enableDirectoryDataAccess': ?enableDirectoryDataAccess,
      'enableSso': ?enableSso,
      'name': ?name,
      'password': ?password,
      'region': ?region,
      'securityGroupId': ?securityGroupId,
      'shortName': ?shortName,
      'size': ?size,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'vpcSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryVpcSettings,
            Map<String, dynamic>
          >(vpcSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessUrl: pulumi.decodeOptionalInput(
        map['accessUrl'],
        pulumi.decodeString,
      ),
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      connectSettings: pulumi.decodeOptionalObjectInput(
        map['connectSettings'],
        DirectoryConnectSettings.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      desiredNumberOfDomainControllers: pulumi.decodeOptionalInput(
        map['desiredNumberOfDomainControllers'],
        pulumi.decodeInt,
      ),
      dnsIpAddresses: pulumi.decodeOptionalInput(
        map['dnsIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      enableDirectoryDataAccess: pulumi.decodeOptionalInput(
        map['enableDirectoryDataAccess'],
        pulumi.decodeBool,
      ),
      enableSso: pulumi.decodeOptionalInput(
        map['enableSso'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      shortName: pulumi.decodeOptionalInput(
        map['shortName'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vpcSettings: pulumi.decodeOptionalObjectInput(
        map['vpcSettings'],
        DirectoryVpcSettings.fromMap,
      ),
    );
  }
}
