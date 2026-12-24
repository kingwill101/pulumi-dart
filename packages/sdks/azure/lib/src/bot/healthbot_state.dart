// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Healthbot resources.
class const HealthbotState({
  /// The management portal url.
  final pulumi.Input<String?>? botManagementPortalUrl,

  /// Specifies The Azure Region where the resource exists. Changing this force a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies The name of the Healthbot Service resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies The name of the Resource Group in which to create the Healthbot Service. changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The name which should be used for the SKU of the service. Possible values are `C0`, `C1`, `F0`, `PES` and `S1`.
  ///
  /// &gt; **Note:** Downgrading to `F0` forces a new resource to be created.
  final pulumi.Input<String?>? skuName,

  /// A mapping of tags which should be assigned to the service.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botManagementPortalUrl': ?botManagementPortalUrl,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botManagementPortalUrl: pulumi.decodeOptionalInput(
        map['botManagementPortalUrl'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
