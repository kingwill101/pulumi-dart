// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserLicense resources.
class const UserLicenseState({
  /// A set of unique identifiers (GUIDs) for the service plans to disable for this license. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? disabledPlans,

  /// The unique identifier (GUID) for the SKU (license) to assign to the user. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? skuId,

  /// The object ID of the user to which the license should be assigned. Changing this forces a new resource to be created.
  ///
  /// &gt; **Group-based licensing** This resource only manages licenses assigned directly to a user. Licenses inherited via group-based licensing are ignored and are not managed by this resource.
  final pulumi.Input<String?>? userObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledPlans': ?disabledPlans,
      'skuId': ?skuId,
      'userObjectId': ?userObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledPlans: pulumi.decodeOptionalInput(
        map['disabledPlans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skuId: pulumi.decodeOptionalInput(map['skuId'], pulumi.decodeString),
      userObjectId: pulumi.decodeOptionalInput(
        map['userObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
