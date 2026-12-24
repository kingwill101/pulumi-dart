// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_contacts_contact.dart';

/// {@template pulumi_keyvault_certificate_contacts_certificate_contacts_args_doc}
/// The set of arguments for CertificateContacts.
/// {@endtemplate}
/// {@macro pulumi_keyvault_certificate_contacts_certificate_contacts_args_doc}
class const CertificateContactsArgs({
  /// One or more `contact` blocks as defined below.
  final pulumi.Input<List<CertificateContactsContact>?>? contacts,

  /// The ID of the Key Vault. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateContactsContact>,
            List<Map<String, dynamic>>
          >(
            contacts,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateContactsContact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyVaultId': keyVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contacts: pulumi.decodeOptionalInput(
        map['contacts'],
        (value) =>
            pulumi.decodeObjectList(value, CertificateContactsContact.fromMap),
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
    );
  }
}
