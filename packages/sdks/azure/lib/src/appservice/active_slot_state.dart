// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ActiveSlot resources.
class const ActiveSlotState({
  /// The name of the App Service within which the Slot exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appServiceName,

  /// The name of the App Service Slot which should be promoted to the Production Slot within the App Service.
  final pulumi.Input<String?>? appServiceSlotName,

  /// The name of the resource group in which the App Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceName': ?appServiceName,
      'appServiceSlotName': ?appServiceSlotName,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceName: pulumi.decodeOptionalInput(
        map['appServiceName'],
        pulumi.decodeString,
      ),
      appServiceSlotName: pulumi.decodeOptionalInput(
        map['appServiceSlotName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
