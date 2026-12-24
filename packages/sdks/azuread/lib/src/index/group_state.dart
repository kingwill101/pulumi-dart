// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_dynamic_membership.dart';

/// Input properties used for looking up and filtering Group resources.
class const GroupState({
  /// The object IDs of administrative units in which the group is a member. If specified, new groups will be created in the scope of the first administrative unit and added to the others. If empty, new groups will be created at the tenant level.
  ///
  /// &gt; **Caution** When using the azuread.AdministrativeUnitMember resource, or the `members` property of the azuread.AdministrativeUnit resource, to manage Administrative Unit membership for a group, you will need to use an `ignoreChanges = [administrativeUnitIds]` lifecycle meta argument for the `azuread.Group` resource, in order to avoid a persistent diff.
  final pulumi.Input<List<String>?>? administrativeUnitIds,

  /// Indicates whether this group can be assigned to an Azure Active Directory role. Defaults to `false`. Can only be set to `true` for security-enabled groups. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? assignableToRole,

  /// Indicates whether new members added to the group will be auto-subscribed to receive email notifications. Can only be set for Unified groups.
  ///
  /// &gt; **Known Permissions Issue** The `autoSubscribeNewMembers` property can only be set when authenticating as a Member user of the tenant and _not_ when authenticating as a Guest user or as a service principal. Please see the [Microsoft Graph Known Issues](https://docs.microsoft.com/en-us/graph/known-issues#groups) documentation.
  final pulumi.Input<bool?>? autoSubscribeNewMembers,

  /// A set of behaviors for a Microsoft 365 group. Possible values are `AllowOnlyMembersToPost`, `HideGroupInOutlook`, `SkipExchangeInstantOn`, `SubscribeMembersToCalendarEventsDisabled`, `SubscribeNewGroupMembers` and `WelcomeEmailDisabled`. See [official documentation](https://docs.microsoft.com/en-us/graph/group-set-options) for more details. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? behaviors,

  /// The description for the group.
  final pulumi.Input<String?>? description,

  /// The display name for the group.
  final pulumi.Input<String?>? displayName,

  /// A `dynamicMembership` block as documented below. Required when `types` contains `DynamicMembership`. Cannot be used with the `members` property.
  final pulumi.Input<GroupDynamicMembership?>? dynamicMembership,

  /// Indicates whether people external to the organization can send messages to the group. Can only be set for Unified groups.
  ///
  /// &gt; **Known Permissions Issue** The `externalSendersAllowed` property can only be set when authenticating as a Member user of the tenant and _not_ when authenticating as a Guest user or as a service principal. Please see the [Microsoft Graph Known Issues](https://docs.microsoft.com/en-us/graph/known-issues#groups) documentation.
  final pulumi.Input<bool?>? externalSendersAllowed,

  /// Indicates whether the group is displayed in certain parts of the Outlook user interface: in the Address Book, in address lists for selecting message recipients, and in the Browse Groups dialog for searching groups. Can only be set for Unified groups.
  ///
  /// &gt; **Known Permissions Issue** The `hideFromAddressLists` property can only be set when authenticating as a Member user of the tenant and _not_ when authenticating as a Guest user or as a service principal. Please see the [Microsoft Graph Known Issues](https://docs.microsoft.com/en-us/graph/known-issues#groups) documentation.
  final pulumi.Input<bool?>? hideFromAddressLists,

  /// Indicates whether the group is displayed in Outlook clients, such as Outlook for Windows and Outlook on the web. Can only be set for Unified groups.
  ///
  /// &gt; **Known Permissions Issue** The `hideFromOutlookClients` property can only be set when authenticating as a Member user of the tenant and _not_ when authenticating as a Guest user or as a service principal. Please see the [Microsoft Graph Known Issues](https://docs.microsoft.com/en-us/graph/known-issues#groups) documentation.
  final pulumi.Input<bool?>? hideFromOutlookClients,

  /// The SMTP address for the group.
  final pulumi.Input<String?>? mail,

  /// Whether the group is a mail enabled, with a shared group mailbox. At least one of `mailEnabled` or `securityEnabled` must be specified. Only Microsoft 365 groups can be mail enabled (see the `types` property).
  final pulumi.Input<bool?>? mailEnabled,

  /// The mail alias for the group, unique in the organisation. Required for mail-enabled groups. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? mailNickname,

  /// A set of members who should be present in this group. Supported object types are Users, Groups or Service Principals. Cannot be used with the `dynamicMembership` block.
  ///
  /// &gt; **Warning** Do not use the `members` property at the same time as the azuread.GroupMember resource for the same group. Doing so will cause a conflict and group members will be removed.
  final pulumi.Input<List<String>?>? members,

  /// The object ID of the group.
  final pulumi.Input<String?>? objectId,

  /// The on-premises FQDN, also called dnsDomainName, synchronised from the on-premises directory when Azure AD Connect is used.
  final pulumi.Input<String?>? onpremisesDomainName,

  /// The on-premises group type that the AAD group will be written as, when writeback is enabled. Possible values are `UniversalDistributionGroup`, `UniversalMailEnabledSecurityGroup`, or `UniversalSecurityGroup`.
  final pulumi.Input<String?>? onpremisesGroupType,

  /// The on-premises NetBIOS name, synchronised from the on-premises directory when Azure AD Connect is used.
  final pulumi.Input<String?>? onpremisesNetbiosName,

  /// The on-premises SAM account name, synchronised from the on-premises directory when Azure AD Connect is used.
  final pulumi.Input<String?>? onpremisesSamAccountName,

  /// The on-premises security identifier (SID), synchronised from the on-premises directory when Azure AD Connect is used.
  final pulumi.Input<String?>? onpremisesSecurityIdentifier,

  /// Whether this group is synchronised from an on-premises directory (`true`), no longer synchronised (`false`), or has never been synchronised (`null`).
  final pulumi.Input<bool?>? onpremisesSyncEnabled,

  /// A set of object IDs of principals that will be granted ownership of the group. Supported object types are users or service principals. By default, the principal being used to execute Terraform is assigned as the sole owner. Groups cannot be created with no owners or have all their owners removed.
  ///
  /// &gt; **Group Ownership**  It's recommended to always specify one or more group owners, including the principal being used to execute Terraform, such as in the example above. When removing group owners, if a user principal has been assigned ownership, the last user cannot be removed as an owner. Microsoft 365 groups are required to always have at least one owner which _must be a user_ (i.e. not a service principal).
  final pulumi.Input<List<String>?>? owners,

  /// The preferred language for a Microsoft 365 group, in ISO 639-1 notation.
  final pulumi.Input<String?>? preferredLanguage,

  /// If `true`, will return an error if an existing group is found with the same name. Defaults to `false`.
  final pulumi.Input<bool?>? preventDuplicateNames,

  /// A set of provisioning options for a Microsoft 365 group. The only supported value is `Team`. See [official documentation](https://docs.microsoft.com/en-us/graph/group-set-options) for details. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? provisioningOptions,

  /// List of email addresses for the group that direct to the same group mailbox.
  final pulumi.Input<List<String>?>? proxyAddresses,

  /// Whether the group is a security group for controlling access to in-app resources. At least one of `securityEnabled` or `mailEnabled` must be specified. A Microsoft 365 group can be security enabled _and_ mail enabled (see the `types` property).
  final pulumi.Input<bool?>? securityEnabled,

  /// The colour theme for a Microsoft 365 group. Possible values are `Blue`, `Green`, `Orange`, `Pink`, `Purple`, `Red` or `Teal`. By default, no theme is set.
  final pulumi.Input<String?>? theme,

  /// A set of group types to configure for the group. Supported values are `DynamicMembership`, which denotes a group with dynamic membership, and `Unified`, which specifies a Microsoft 365 group. Required when `mailEnabled` is true. Changing this forces a new resource to be created.
  ///
  /// &gt; **Supported Group Types** At present, only security groups and Microsoft 365 groups can be created or managed with this resource. Distribution groups and mail-enabled security groups are not supported. Microsoft 365 groups can be security-enabled.
  final pulumi.Input<List<String>?>? types,

  /// The group join policy and group content visibility. Possible values are `Private`, `Public`, or `Hiddenmembership`. Only Microsoft 365 groups can have `Hiddenmembership` visibility and this value must be set when the group is created. By default, security groups will receive `Private` visibility and Microsoft 365 groups will receive `Public` visibility.
  ///
  /// &gt; **Group Name Uniqueness** Group names are not unique within Azure Active Directory. Use the `preventDuplicateNames` argument to check for existing groups if you want to avoid name collisions.
  final pulumi.Input<String?>? visibility,

  /// Whether the group will be written back to the configured on-premises Active Directory when Azure AD Connect is used.
  final pulumi.Input<bool?>? writebackEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeUnitIds': ?administrativeUnitIds,
      'assignableToRole': ?assignableToRole,
      'autoSubscribeNewMembers': ?autoSubscribeNewMembers,
      'behaviors': ?behaviors,
      'description': ?description,
      'displayName': ?displayName,
      'dynamicMembership':
          ?pulumi.Input.mapOptionalInputValue<
            GroupDynamicMembership,
            Map<String, dynamic>
          >(dynamicMembership, (value) => value.toMap()),
      'externalSendersAllowed': ?externalSendersAllowed,
      'hideFromAddressLists': ?hideFromAddressLists,
      'hideFromOutlookClients': ?hideFromOutlookClients,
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
      'preventDuplicateNames': ?preventDuplicateNames,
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
      administrativeUnitIds: pulumi.decodeOptionalInput(
        map['administrativeUnitIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      assignableToRole: pulumi.decodeOptionalInput(
        map['assignableToRole'],
        pulumi.decodeBool,
      ),
      autoSubscribeNewMembers: pulumi.decodeOptionalInput(
        map['autoSubscribeNewMembers'],
        pulumi.decodeBool,
      ),
      behaviors: pulumi.decodeOptionalInput(
        map['behaviors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      dynamicMembership: pulumi.decodeOptionalObjectInput(
        map['dynamicMembership'],
        GroupDynamicMembership.fromMap,
      ),
      externalSendersAllowed: pulumi.decodeOptionalInput(
        map['externalSendersAllowed'],
        pulumi.decodeBool,
      ),
      hideFromAddressLists: pulumi.decodeOptionalInput(
        map['hideFromAddressLists'],
        pulumi.decodeBool,
      ),
      hideFromOutlookClients: pulumi.decodeOptionalInput(
        map['hideFromOutlookClients'],
        pulumi.decodeBool,
      ),
      mail: pulumi.decodeOptionalInput(map['mail'], pulumi.decodeString),
      mailEnabled: pulumi.decodeOptionalInput(
        map['mailEnabled'],
        pulumi.decodeBool,
      ),
      mailNickname: pulumi.decodeOptionalInput(
        map['mailNickname'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      onpremisesDomainName: pulumi.decodeOptionalInput(
        map['onpremisesDomainName'],
        pulumi.decodeString,
      ),
      onpremisesGroupType: pulumi.decodeOptionalInput(
        map['onpremisesGroupType'],
        pulumi.decodeString,
      ),
      onpremisesNetbiosName: pulumi.decodeOptionalInput(
        map['onpremisesNetbiosName'],
        pulumi.decodeString,
      ),
      onpremisesSamAccountName: pulumi.decodeOptionalInput(
        map['onpremisesSamAccountName'],
        pulumi.decodeString,
      ),
      onpremisesSecurityIdentifier: pulumi.decodeOptionalInput(
        map['onpremisesSecurityIdentifier'],
        pulumi.decodeString,
      ),
      onpremisesSyncEnabled: pulumi.decodeOptionalInput(
        map['onpremisesSyncEnabled'],
        pulumi.decodeBool,
      ),
      owners: pulumi.decodeOptionalInput(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredLanguage: pulumi.decodeOptionalInput(
        map['preferredLanguage'],
        pulumi.decodeString,
      ),
      preventDuplicateNames: pulumi.decodeOptionalInput(
        map['preventDuplicateNames'],
        pulumi.decodeBool,
      ),
      provisioningOptions: pulumi.decodeOptionalInput(
        map['provisioningOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proxyAddresses: pulumi.decodeOptionalInput(
        map['proxyAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityEnabled: pulumi.decodeOptionalInput(
        map['securityEnabled'],
        pulumi.decodeBool,
      ),
      theme: pulumi.decodeOptionalInput(map['theme'], pulumi.decodeString),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
      writebackEnabled: pulumi.decodeOptionalInput(
        map['writebackEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
