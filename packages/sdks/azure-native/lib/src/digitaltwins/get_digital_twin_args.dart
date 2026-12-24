// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_digitaltwins_get_digital_twin_args_doc}
/// Arguments for getDigitalTwin.
/// {@endtemplate}
/// {@macro pulumi_digitaltwins_get_digital_twin_args_doc}
class const GetDigitalTwinArgs({
  /// The name of the resource group that contains the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
