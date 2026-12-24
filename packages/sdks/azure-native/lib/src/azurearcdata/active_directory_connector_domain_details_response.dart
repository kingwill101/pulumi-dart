// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_domain_controllers_response.dart';

/// Active Directory domain details
class ActiveDirectoryConnectorDomainDetailsResponse {
  /// null
  final pulumi.Input<ActiveDirectoryDomainControllersResponse?>?
  domainControllers;

  /// NETBIOS name of the Active Directory domain.
  final pulumi.Input<String?>? netbiosDomainName;

  /// The distinguished name of the Active Directory Organizational Unit.
  final pulumi.Input<String?>? ouDistinguishedName;

  /// Name (uppercase) of the Active Directory domain that this AD connector will be associated with.
  final pulumi.Input<String> realm;

  /// The service account provisioning mode for this Active Directory connector.
  final pulumi.Input<String?>? serviceAccountProvisioning;

  /// Creates a new [ActiveDirectoryConnectorDomainDetailsResponse].
  /// [domainControllers] null
  /// [netbiosDomainName] NETBIOS name of the Active Directory domain.
  /// [ouDistinguishedName] The distinguished name of the Active Directory Organizational Unit.
  /// [realm] Name (uppercase) of the Active Directory domain that this AD connector will be associated with.
  /// [serviceAccountProvisioning] The service account provisioning mode for this Active Directory connector.
  new({
    this.domainControllers,
    this.netbiosDomainName,
    this.ouDistinguishedName,
    required this.realm,
    pulumi.Input<String?>? serviceAccountProvisioning,
  }) : serviceAccountProvisioning =
           serviceAccountProvisioning ?? pulumi.Input.fromValue('manual');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainControllers':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveDirectoryDomainControllersResponse,
            Map<String, dynamic>
          >(domainControllers, (value) => value.toMap()),
      'netbiosDomainName': ?netbiosDomainName,
      'ouDistinguishedName': ?ouDistinguishedName,
      'realm': realm,
      'serviceAccountProvisioning': ?serviceAccountProvisioning,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainControllers: pulumi.decodeOptionalObjectInput(
        map['domainControllers'],
        ActiveDirectoryDomainControllersResponse.fromMap,
      ),
      netbiosDomainName: pulumi.decodeOptionalInput(
        map['netbiosDomainName'],
        pulumi.decodeString,
      ),
      ouDistinguishedName: pulumi.decodeOptionalInput(
        map['ouDistinguishedName'],
        pulumi.decodeString,
      ),
      realm: pulumi.decodeInput(map['realm'], pulumi.decodeString),
      serviceAccountProvisioning: pulumi.decodeOptionalInput(
        map['serviceAccountProvisioning'],
        pulumi.decodeString,
      ),
    );
  }
}
