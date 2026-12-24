// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_image_definition_args_doc}
/// The set of arguments for ImageDefinition.
/// {@endtemplate}
/// {@macro pulumi_testbase_image_definition_args_doc}
class const ImageDefinitionArgs({
  /// Custom image architecture.
  required final pulumi.Input<dynamic> architecture,

  /// The resource name of the test base image definition.
  final pulumi.Input<String?>? imageDefinitionName,

  /// Custom image OS state.
  required final pulumi.Input<dynamic> osState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Custom image security type.
  required final pulumi.Input<dynamic> securityType,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'imageDefinitionName': ?imageDefinitionName,
      'osState': osState,
      'resourceGroupName': resourceGroupName,
      'securityType': securityType,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(map['architecture'], (value) => value),
      imageDefinitionName: pulumi.decodeOptionalInput(
        map['imageDefinitionName'],
        pulumi.decodeString,
      ),
      osState: pulumi.decodeInput(map['osState'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityType: pulumi.decodeInput(map['securityType'], (value) => value),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
