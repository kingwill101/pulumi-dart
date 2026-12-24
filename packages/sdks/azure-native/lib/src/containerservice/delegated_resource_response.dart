// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Delegated resource properties - internal use only.
class const DelegatedResourceResponse({
  /// The source resource location - internal use only.
  final pulumi.Input<String?>? location,

  /// The delegation id of the referral delegation (optional) - internal use only.
  final pulumi.Input<String?>? referralResource,

  /// The ARM resource id of the delegated resource - internal use only.
  final pulumi.Input<String?>? resourceId,

  /// The tenant id of the delegated resource - internal use only.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'referralResource': ?referralResource,
      'resourceId': ?resourceId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      referralResource: pulumi.decodeOptionalInput(
        map['referralResource'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
