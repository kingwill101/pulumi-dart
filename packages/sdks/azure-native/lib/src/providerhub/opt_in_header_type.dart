import 'package:pulumi/pulumi.dart' as pulumi;

/// The opt in headers.
enum OptInHeaderType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  signedUserToken("SignedUserToken"),
  clientGroupMembership("ClientGroupMembership"),
  signedAuxiliaryTokens("SignedAuxiliaryTokens"),
  unboundedClientGroupMembership("UnboundedClientGroupMembership"),
  privateLinkId("PrivateLinkId"),
  privateLinkResourceId("PrivateLinkResourceId"),
  managementGroupAncestorsEncoded("ManagementGroupAncestorsEncoded"),
  privateLinkVnetTrafficTag("PrivateLinkVnetTrafficTag"),
  resourceGroupLocation("ResourceGroupLocation"),
  clientPrincipalNameEncoded("ClientPrincipalNameEncoded"),
  mSIResourceIdEncoded("MSIResourceIdEncoded");

  static OptInHeaderType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "SignedUserToken" => .signedUserToken,
    "ClientGroupMembership" => .clientGroupMembership,
    "SignedAuxiliaryTokens" => .signedAuxiliaryTokens,
    "UnboundedClientGroupMembership" => .unboundedClientGroupMembership,
    "PrivateLinkId" => .privateLinkId,
    "PrivateLinkResourceId" => .privateLinkResourceId,
    "ManagementGroupAncestorsEncoded" => .managementGroupAncestorsEncoded,
    "PrivateLinkVnetTrafficTag" => .privateLinkVnetTrafficTag,
    "ResourceGroupLocation" => .resourceGroupLocation,
    "ClientPrincipalNameEncoded" => .clientPrincipalNameEncoded,
    "MSIResourceIdEncoded" => .mSIResourceIdEncoded,
    _ => throw ArgumentError('Unknown OptInHeaderType value: $value'),
  };
}
