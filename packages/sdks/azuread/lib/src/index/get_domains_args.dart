// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_domains_get_domains_args_doc}
/// Arguments for getDomains.
/// {@endtemplate}
/// {@macro pulumi_index_get_domains_get_domains_args_doc}
class const GetDomainsArgs({
  /// Set to `true` to only return domains whose DNS is managed by Microsoft 365. Defaults to `false`.
  final pulumi.Input<bool?>? adminManaged,

  /// Set to `true` if unverified Azure AD domains should be included. Defaults to `false`.
  final pulumi.Input<bool?>? includeUnverified,

  /// Set to `true` to only return the default domain.
  final pulumi.Input<bool?>? onlyDefault,

  /// Set to `true` to only return the initial domain, which is your primary Azure Active Directory tenant domain. Defaults to `false`.
  final pulumi.Input<bool?>? onlyInitial,

  /// Set to `true` to only return verified root domains. Excludes subdomains and unverified domains.
  final pulumi.Input<bool?>? onlyRoot,

  /// A list of supported services that must be supported by a domain. Possible values include `Email`, `Sharepoint`, `EmailInternalRelayOnly`, `OfficeCommunicationsOnline`, `SharePointDefaultDomain`, `FullRedelegation`, `SharePointPublic`, `OrgIdAuthentication`, `Yammer` and `Intune`.
  ///
  /// &gt; **Note on filters** If `includeUnverified` is set to `true`, you cannot specify `onlyDefault` or `onlyInitial`. Additionally, you cannot combine `onlyDefault` with `onlyInitial`.
  final pulumi.Input<List<String>?>? supportsServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminManaged': ?adminManaged,
      'includeUnverified': ?includeUnverified,
      'onlyDefault': ?onlyDefault,
      'onlyInitial': ?onlyInitial,
      'onlyRoot': ?onlyRoot,
      'supportsServices': ?supportsServices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminManaged: pulumi.decodeOptionalInput(
        map['adminManaged'],
        pulumi.decodeBool,
      ),
      includeUnverified: pulumi.decodeOptionalInput(
        map['includeUnverified'],
        pulumi.decodeBool,
      ),
      onlyDefault: pulumi.decodeOptionalInput(
        map['onlyDefault'],
        pulumi.decodeBool,
      ),
      onlyInitial: pulumi.decodeOptionalInput(
        map['onlyInitial'],
        pulumi.decodeBool,
      ),
      onlyRoot: pulumi.decodeOptionalInput(map['onlyRoot'], pulumi.decodeBool),
      supportsServices: pulumi.decodeOptionalInput(
        map['supportsServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
