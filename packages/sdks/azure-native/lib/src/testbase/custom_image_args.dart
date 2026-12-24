// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_custom_image_args_doc}
/// The set of arguments for CustomImage.
/// {@endtemplate}
/// {@macro pulumi_testbase_custom_image_args_doc}
class CustomImageArgs {
  /// The resource name of the test base custom image.
  final pulumi.Input<String?>? customImageName;

  /// Image definition name.
  final pulumi.Input<String> definitionName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Custom image source type.
  final pulumi.Input<dynamic> source;

  /// The resource name of the Test Base Account.
  final pulumi.Input<String> testBaseAccountName;

  /// Image version name.
  final pulumi.Input<String> versionName;

  /// The Id of the associated VHD resource.
  final pulumi.Input<String?>? vhdId;

  /// Creates a new [CustomImageArgs].
  /// [customImageName] The resource name of the test base custom image.
  /// [definitionName] Image definition name.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [source] Custom image source type.
  /// [testBaseAccountName] The resource name of the Test Base Account.
  /// [versionName] Image version name.
  /// [vhdId] The Id of the associated VHD resource.
  new({
    this.customImageName,
    required this.definitionName,
    required this.resourceGroupName,
    pulumi.Input<dynamic>? source,
    required this.testBaseAccountName,
    required this.versionName,
    this.vhdId,
  }) : source = source ?? pulumi.Input.fromValue('VHD');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customImageName': ?customImageName,
      'definitionName': definitionName,
      'resourceGroupName': resourceGroupName,
      'source': source,
      'testBaseAccountName': testBaseAccountName,
      'versionName': versionName,
      'vhdId': ?vhdId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customImageName: pulumi.decodeOptionalInput(
        map['customImageName'],
        pulumi.decodeString,
      ),
      definitionName: pulumi.decodeInput(
        map['definitionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], (value) => value),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
      versionName: pulumi.decodeInput(map['versionName'], pulumi.decodeString),
      vhdId: pulumi.decodeOptionalInput(map['vhdId'], pulumi.decodeString),
    );
  }
}
