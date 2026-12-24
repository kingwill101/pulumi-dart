// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_system_association_cache_attributes.dart';

/// {@template pulumi_storagegateway_file_system_association_file_system_association_args_doc}
/// The set of arguments for FileSystemAssociation.
/// {@endtemplate}
/// {@macro pulumi_storagegateway_file_system_association_file_system_association_args_doc}
class const FileSystemAssociationArgs({
  /// ARN of the storage used for the audit logs.
  final pulumi.Input<String?>? auditDestinationArn,

  /// Refresh cache information. see Cache Attributes for more details.
  final pulumi.Input<FileSystemAssociationCacheAttributes?>? cacheAttributes,

  /// ARN of the gateway.
  required final pulumi.Input<String> gatewayArn,

  /// ARN of the Amazon FSx file system to associate with the FSx File Gateway.
  required final pulumi.Input<String> locationArn,

  /// The password of the user credential.
  required final pulumi.Input<String> password,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The user name of the user credential that has permission to access the root share of the Amazon FSx file system. The user account must belong to the Amazon FSx delegated admin user group.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditDestinationArn': ?auditDestinationArn,
      'cacheAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemAssociationCacheAttributes,
            Map<String, dynamic>
          >(cacheAttributes, (value) => value.toMap()),
      'gatewayArn': gatewayArn,
      'locationArn': locationArn,
      'password': password,
      'region': ?region,
      'tags': ?tags,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditDestinationArn: pulumi.decodeOptionalInput(
        map['auditDestinationArn'],
        pulumi.decodeString,
      ),
      cacheAttributes: pulumi.decodeOptionalObjectInput(
        map['cacheAttributes'],
        FileSystemAssociationCacheAttributes.fromMap,
      ),
      gatewayArn: pulumi.decodeInput(map['gatewayArn'], pulumi.decodeString),
      locationArn: pulumi.decodeInput(map['locationArn'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
