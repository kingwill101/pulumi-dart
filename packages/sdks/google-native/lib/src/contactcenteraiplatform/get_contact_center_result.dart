// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'admin_user_response.dart';
import 'instance_config_response.dart';
import 'samlparams_response.dart';
import 'uris_response.dart';

/// Result data returned by getContactCenter.
class const GetContactCenterResult({
  /// Optional. Info about the first admin user, such as given name and family name.
  final AdminUserResponse? adminUser,

  /// Optional. Whether to enable users to be created in the CCAIP-instance concurrently to having users in Cloud identity
  final bool? ccaipManagedUsers,

  /// [Output only] Create time stamp
  final String? createTime,

  /// Immutable. At least 2 and max 16 char long, must conform to [RFC 1035](https://www.ietf.org/rfc/rfc1035.txt).
  final String? customerDomainPrefix,

  /// A user friendly name for the ContactCenter.
  final String? displayName,

  /// The configuration of this instance, it is currently immutable once created.
  final InstanceConfigResponse? instanceConfig,

  /// Immutable. The KMS key name to encrypt the user input (`ContactCenter`).
  final String? kmsKey,

  /// Labels as key value pairs
  final Map<String, String>? labels,

  /// name of resource
  final String? name,

  /// Optional. Params that sets up Google as IdP.
  final SAMLParamsResponse? samlParams,

  /// The state of this contact center.
  final String? state,

  /// [Output only] Update time stamp
  final String? updateTime,

  /// URIs to access the deployed ContactCenters.
  final URIsResponse? uris,

  /// Optional. Email address of the first admin user.
  final String? userEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUser': ?adminUser?.toMap(),
      'ccaipManagedUsers': ?ccaipManagedUsers,
      'createTime': ?createTime,
      'customerDomainPrefix': ?customerDomainPrefix,
      'displayName': ?displayName,
      'instanceConfig': ?instanceConfig?.toMap(),
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'name': ?name,
      'samlParams': ?samlParams?.toMap(),
      'state': ?state,
      'updateTime': ?updateTime,
      'uris': ?uris?.toMap(),
      'userEmail': ?userEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUser: pulumi.decodeNullableObject(
        map['adminUser'],
        AdminUserResponse.fromMap,
      ),
      ccaipManagedUsers: pulumi.decodeOptional(
        map['ccaipManagedUsers'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      customerDomainPrefix: pulumi.decodeOptional(
        map['customerDomainPrefix'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      instanceConfig: pulumi.decodeNullableObject(
        map['instanceConfig'],
        InstanceConfigResponse.fromMap,
      ),
      kmsKey: pulumi.decodeOptional(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      samlParams: pulumi.decodeNullableObject(
        map['samlParams'],
        SAMLParamsResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      uris: pulumi.decodeNullableObject(map['uris'], URIsResponse.fromMap),
      userEmail: pulumi.decodeOptional(map['userEmail'], pulumi.decodeString),
    );
  }
}
