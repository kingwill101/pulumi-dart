// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_group_license_group_license_args_doc}
/// The set of arguments for GroupLicense.
/// {@endtemplate}
/// {@macro pulumi_index_group_license_group_license_args_doc}
class const GroupLicenseArgs({
  /// A set of unique identifiers (GUIDs) for the service plans to disable for this license. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? disabledPlans,

  /// The object ID of the group to which the license should be assigned. Changing this forces a new resource to be created.
  required final pulumi.Input<String> groupObjectId,

  /// The unique identifier (GUID) for the SKU (license) to assign to the group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> skuId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledPlans': ?disabledPlans,
      'groupObjectId': groupObjectId,
      'skuId': skuId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledPlans: pulumi.decodeOptionalInput(
        map['disabledPlans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupObjectId: pulumi.decodeInput(
        map['groupObjectId'],
        pulumi.decodeString,
      ),
      skuId: pulumi.decodeInput(map['skuId'], pulumi.decodeString),
    );
  }
}
