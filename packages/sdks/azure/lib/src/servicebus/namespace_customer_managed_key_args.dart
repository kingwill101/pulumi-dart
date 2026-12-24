// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_namespace_customer_managed_key_namespace_customer_managed_key_args_doc}
/// The set of arguments for NamespaceCustomerManagedKey.
/// {@endtemplate}
/// {@macro pulumi_servicebus_namespace_customer_managed_key_namespace_customer_managed_key_args_doc}
class const NamespaceCustomerManagedKeyArgs({
  /// Used to specify whether enable Infrastructure Encryption. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? infrastructureEncryptionEnabled,

  /// The ID of the Key Vault Key which should be used to Encrypt the data in this Service Bus Namespace.
  required final pulumi.Input<String> keyVaultKeyId,

  /// The ID of the Service Bus namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> namespaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureEncryptionEnabled': ?infrastructureEncryptionEnabled,
      'keyVaultKeyId': keyVaultKeyId,
      'namespaceId': namespaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureEncryptionEnabled: pulumi.decodeOptionalInput(
        map['infrastructureEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
    );
  }
}
