// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_dynamic_membership.dart';

/// Result data returned by getGroup.
class const GetGroupResult({
  /// Indicates whether this group can be assigned to an Azure Active Directory role.
  final bool? assignableToRole,

  /// Indicates whether new members added to the group will be auto-subscribed to receive email notifications. Only set for Unified groups.
  final bool? autoSubscribeNewMembers,

  /// A list of behaviors for a Microsoft 365 group, such as `AllowOnlyMembersToPost`, `HideGroupInOutlook`, `SubscribeNewGroupMembers` and `WelcomeEmailDisabled`. See [official documentation](https://docs.microsoft.com/en-us/graph/group-set-options) for more details.
  final List<String>? behaviors,

  /// The optional description of the group.
  final String? description,

  /// The display name for the group.
  final String? displayName,

  /// A `dynamicMembership` block as documented below.
  final List<GetGroupDynamicMembership>? dynamicMemberships,

  /// Indicates whether people external to the organization can send messages to the group. Only set for Unified groups.
  final bool? externalSendersAllowed,

  /// Indicates whether the group is displayed in certain parts of the Outlook user interface: in the Address Book, in address lists for selecting message recipients, and in the Browse Groups dialog for searching groups. Only set for Unified groups.
  final bool? hideFromAddressLists,

  /// Indicates whether the group is displayed in Outlook clients, such as Outlook for Windows and Outlook on the web. Only set for Unified groups.
  final bool? hideFromOutlookClients,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includeTransitiveMembers,

  /// The SMTP address for the group.
  final String? mail,

  /// Whether the group is mail-enabled.
  final bool? mailEnabled,

  /// The mail alias for the group, unique in the organisation.
  final String? mailNickname,

  /// List of object IDs of the group members. When `includeTransitiveMembers` is `true`, contains a list of object IDs of all transitive group members.
  final List<String>? members,

  /// The object ID of the group.
  final String? objectId,

  /// The on-premises FQDN, also called dnsDomainName, synchronised from the on-premises directory when Azure AD Connect is used.
  final String? onpremisesDomainName,

  /// The on-premises group type that the AAD group will be written as, when writeback is enabled. Possible values are `UniversalDistributionGroup`, `UniversalMailEnabledSecurityGroup`, or `UniversalSecurityGroup`.
  final String? onpremisesGroupType,

  /// The on-premises NetBIOS name, synchronised from the on-premises directory when Azure AD Connect is used.
  final String? onpremisesNetbiosName,

  /// The on-premises SAM account name, synchronised from the on-premises directory when Azure AD Connect is used.
  final String? onpremisesSamAccountName,

  /// The on-premises security identifier (SID), synchronised from the on-premises directory when Azure AD Connect is used.
  final String? onpremisesSecurityIdentifier,

  /// Whether this group is synchronised from an on-premises directory (`true`), no longer synchronised (`false`), or has never been synchronised (`null`).
  final bool? onpremisesSyncEnabled,

  /// List of object IDs of the group owners.
  final List<String>? owners,

  /// The preferred language for a Microsoft 365 group, in ISO 639-1 notation.
  final String? preferredLanguage,

  /// A list of provisioning options for a Microsoft 365 group, such as `Team`. See [official documentation](https://docs.microsoft.com/en-us/graph/group-set-options) for details.
  final List<String>? provisioningOptions,

  /// List of email addresses for the group that direct to the same group mailbox.
  final List<String>? proxyAddresses,

  /// Whether the group is a security group.
  final bool? securityEnabled,

  /// The colour theme for a Microsoft 365 group. Possible values are `Blue`, `Green`, `Orange`, `Pink`, `Purple`, `Red` or `Teal`. When no theme is set, the value is `null`.
  final String? theme,

  /// A list of group types configured for the group. Supported values are `DynamicMembership`, which denotes a group with dynamic membership, and `Unified`, which specifies a Microsoft 365 group.
  final List<String>? types,

  /// The group join policy and group content visibility. Possible values are `Private`, `Public`, or `Hiddenmembership`. Only Microsoft 365 groups can have `Hiddenmembership` visibility.
  final String? visibility,

  /// Whether the group will be written back to the configured on-premises Active Directory when Azure AD Connect is used.
  final bool? writebackEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignableToRole': ?assignableToRole,
      'autoSubscribeNewMembers': ?autoSubscribeNewMembers,
      'behaviors': ?behaviors,
      'description': ?description,
      'displayName': ?displayName,
      'dynamicMemberships': ?switch (dynamicMemberships) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGroupDynamicMembership,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'externalSendersAllowed': ?externalSendersAllowed,
      'hideFromAddressLists': ?hideFromAddressLists,
      'hideFromOutlookClients': ?hideFromOutlookClients,
      'id': ?id,
      'includeTransitiveMembers': ?includeTransitiveMembers,
      'mail': ?mail,
      'mailEnabled': ?mailEnabled,
      'mailNickname': ?mailNickname,
      'members': ?members,
      'objectId': ?objectId,
      'onpremisesDomainName': ?onpremisesDomainName,
      'onpremisesGroupType': ?onpremisesGroupType,
      'onpremisesNetbiosName': ?onpremisesNetbiosName,
      'onpremisesSamAccountName': ?onpremisesSamAccountName,
      'onpremisesSecurityIdentifier': ?onpremisesSecurityIdentifier,
      'onpremisesSyncEnabled': ?onpremisesSyncEnabled,
      'owners': ?owners,
      'preferredLanguage': ?preferredLanguage,
      'provisioningOptions': ?provisioningOptions,
      'proxyAddresses': ?proxyAddresses,
      'securityEnabled': ?securityEnabled,
      'theme': ?theme,
      'types': ?types,
      'visibility': ?visibility,
      'writebackEnabled': ?writebackEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignableToRole: pulumi.decodeOptional(
        map['assignableToRole'],
        pulumi.decodeBool,
      ),
      autoSubscribeNewMembers: pulumi.decodeOptional(
        map['autoSubscribeNewMembers'],
        pulumi.decodeBool,
      ),
      behaviors: pulumi.decodeOptional(
        map['behaviors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      dynamicMemberships: pulumi.decodeOptional(
        map['dynamicMemberships'],
        (value) =>
            pulumi.decodeObjectList(value, GetGroupDynamicMembership.fromMap),
      ),
      externalSendersAllowed: pulumi.decodeOptional(
        map['externalSendersAllowed'],
        pulumi.decodeBool,
      ),
      hideFromAddressLists: pulumi.decodeOptional(
        map['hideFromAddressLists'],
        pulumi.decodeBool,
      ),
      hideFromOutlookClients: pulumi.decodeOptional(
        map['hideFromOutlookClients'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeTransitiveMembers: pulumi.decodeOptional(
        map['includeTransitiveMembers'],
        pulumi.decodeBool,
      ),
      mail: pulumi.decodeOptional(map['mail'], pulumi.decodeString),
      mailEnabled: pulumi.decodeOptional(map['mailEnabled'], pulumi.decodeBool),
      mailNickname: pulumi.decodeOptional(
        map['mailNickname'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptional(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      onpremisesDomainName: pulumi.decodeOptional(
        map['onpremisesDomainName'],
        pulumi.decodeString,
      ),
      onpremisesGroupType: pulumi.decodeOptional(
        map['onpremisesGroupType'],
        pulumi.decodeString,
      ),
      onpremisesNetbiosName: pulumi.decodeOptional(
        map['onpremisesNetbiosName'],
        pulumi.decodeString,
      ),
      onpremisesSamAccountName: pulumi.decodeOptional(
        map['onpremisesSamAccountName'],
        pulumi.decodeString,
      ),
      onpremisesSecurityIdentifier: pulumi.decodeOptional(
        map['onpremisesSecurityIdentifier'],
        pulumi.decodeString,
      ),
      onpremisesSyncEnabled: pulumi.decodeOptional(
        map['onpremisesSyncEnabled'],
        pulumi.decodeBool,
      ),
      owners: pulumi.decodeOptional(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredLanguage: pulumi.decodeOptional(
        map['preferredLanguage'],
        pulumi.decodeString,
      ),
      provisioningOptions: pulumi.decodeOptional(
        map['provisioningOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proxyAddresses: pulumi.decodeOptional(
        map['proxyAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityEnabled: pulumi.decodeOptional(
        map['securityEnabled'],
        pulumi.decodeBool,
      ),
      theme: pulumi.decodeOptional(map['theme'], pulumi.decodeString),
      types: pulumi.decodeOptional(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      visibility: pulumi.decodeOptional(map['visibility'], pulumi.decodeString),
      writebackEnabled: pulumi.decodeOptional(
        map['writebackEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
