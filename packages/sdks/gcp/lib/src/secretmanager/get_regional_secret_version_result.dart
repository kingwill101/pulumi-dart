// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regional_secret_version_customer_managed_encryption.dart';

/// Result data returned by getRegionalSecretVersion.
class const GetRegionalSecretVersionResult({
  /// The time at which the regional secret was created.
  final String? createTime,

  /// The customer-managed encryption configuration of the regional secret. Structure is documented below.
  final List<GetRegionalSecretVersionCustomerManagedEncryption>?
  customerManagedEncryptions,

  /// The time at which the regional secret was destroyed. Only present if state is DESTROYED.
  final String? destroyTime,

  /// True if the current state of the regional SecretVersion is enabled.
  final bool? enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? isSecretDataBase64,
  final String? location,

  /// The resource name of the regional SecretVersion. Format:
  /// `projects/{{project}}/locations/{{location}}/secrets/{{secret_id}}/versions/{{version}}`
  final String? name,
  final String? project,
  final String? secret,

  /// The secret data. No larger than 64KiB.
  final String? secretData,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'customerManagedEncryptions': ?switch (customerManagedEncryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionalSecretVersionCustomerManagedEncryption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'destroyTime': ?destroyTime,
      'enabled': ?enabled,
      'id': ?id,
      'isSecretDataBase64': ?isSecretDataBase64,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'secret': ?secret,
      'secretData': ?secretData,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      customerManagedEncryptions: pulumi.decodeOptional(
        map['customerManagedEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalSecretVersionCustomerManagedEncryption.fromMap,
        ),
      ),
      destroyTime: pulumi.decodeOptional(
        map['destroyTime'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isSecretDataBase64: pulumi.decodeOptional(
        map['isSecretDataBase64'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeString),
      secretData: pulumi.decodeOptional(map['secretData'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
