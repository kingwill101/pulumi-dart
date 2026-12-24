// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Private Link Association Properties.
class const PrivateLinkAssociationPropertiesExpandedResponse({
  /// The rmpl Resource ID.
  final pulumi.Input<String?>? privateLink,
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The scope of the private link association.
  final pulumi.Input<String?>? scope,

  /// The TenantID.
  final pulumi.Input<String?>? tenantID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateLink': ?privateLink,
      'publicNetworkAccess': ?publicNetworkAccess,
      'scope': ?scope,
      'tenantID': ?tenantID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateLink: pulumi.decodeOptionalInput(
        map['privateLink'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tenantID: pulumi.decodeOptionalInput(
        map['tenantID'],
        pulumi.decodeString,
      ),
    );
  }
}
