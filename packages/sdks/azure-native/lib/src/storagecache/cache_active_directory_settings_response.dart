// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_active_directory_settings_response_credentials.dart';

/// Active Directory settings used to join a cache to a domain.
class const CacheActiveDirectorySettingsResponse({
  /// The NetBIOS name to assign to the HPC Cache when it joins the Active Directory domain as a server. Length must 1-15 characters from the class [-0-9a-zA-Z].
  required final pulumi.Input<String> cacheNetBiosName,

  /// Active Directory admin credentials used to join the HPC Cache to a domain.
  final pulumi.Input<CacheActiveDirectorySettingsResponseCredentials?>?
  credentials,

  /// True if the HPC Cache is joined to the Active Directory domain.
  required final pulumi.Input<String> domainJoined,

  /// The fully qualified domain name of the Active Directory domain controller.
  required final pulumi.Input<String> domainName,

  /// The Active Directory domain's NetBIOS name.
  required final pulumi.Input<String> domainNetBiosName,

  /// Primary DNS IP address used to resolve the Active Directory domain controller's fully qualified domain name.
  required final pulumi.Input<String> primaryDnsIpAddress,

  /// Secondary DNS IP address used to resolve the Active Directory domain controller's fully qualified domain name.
  final pulumi.Input<String?>? secondaryDnsIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNetBiosName': cacheNetBiosName,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            CacheActiveDirectorySettingsResponseCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'domainJoined': domainJoined,
      'domainName': domainName,
      'domainNetBiosName': domainNetBiosName,
      'primaryDnsIpAddress': primaryDnsIpAddress,
      'secondaryDnsIpAddress': ?secondaryDnsIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNetBiosName: pulumi.decodeInput(
        map['cacheNetBiosName'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        CacheActiveDirectorySettingsResponseCredentials.fromMap,
      ),
      domainJoined: pulumi.decodeInput(
        map['domainJoined'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainNetBiosName: pulumi.decodeInput(
        map['domainNetBiosName'],
        pulumi.decodeString,
      ),
      primaryDnsIpAddress: pulumi.decodeInput(
        map['primaryDnsIpAddress'],
        pulumi.decodeString,
      ),
      secondaryDnsIpAddress: pulumi.decodeOptionalInput(
        map['secondaryDnsIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
