// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupLicense resources.
class const GroupLicenseState({
  /// A set of unique identifiers (GUIDs) for the service plans to disable for this license. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? disabledPlans,

  /// The object ID of the group to which the license should be assigned. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? groupObjectId,

  /// The unique identifier (GUID) for the SKU (license) to assign to the group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? skuId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledPlans': ?disabledPlans,
      'groupObjectId': ?groupObjectId,
      'skuId': ?skuId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledPlans: pulumi.decodeOptionalInput(
        map['disabledPlans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupObjectId: pulumi.decodeOptionalInput(
        map['groupObjectId'],
        pulumi.decodeString,
      ),
      skuId: pulumi.decodeOptionalInput(map['skuId'], pulumi.decodeString),
    );
  }
}
