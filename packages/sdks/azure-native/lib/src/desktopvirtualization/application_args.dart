// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_application_args_doc}
class const ApplicationArgs({
  /// The name of the application group
  required final pulumi.Input<String> applicationGroupName,

  /// The name of the application within the specified application group
  final pulumi.Input<String?>? applicationName,

  /// Resource Type of Application.
  final pulumi.Input<dynamic>? applicationType,

  /// Command Line Arguments for Application.
  final pulumi.Input<String?>? commandLineArguments,

  /// Specifies whether this published application can be launched with command line arguments provided by the client, command line arguments specified at publish time, or no command line arguments at all.
  required final pulumi.Input<dynamic> commandLineSetting,

  /// Description of Application.
  final pulumi.Input<String?>? description,

  /// Specifies a path for the executable file for the application.
  final pulumi.Input<String?>? filePath,

  /// Friendly name of Application.
  final pulumi.Input<String?>? friendlyName,

  /// Index of the icon.
  final pulumi.Input<int?>? iconIndex,

  /// Path to icon.
  final pulumi.Input<String?>? iconPath,

  /// Specifies the package application Id for MSIX applications
  final pulumi.Input<String?>? msixPackageApplicationId,

  /// Specifies the package family name for MSIX applications
  final pulumi.Input<String?>? msixPackageFamilyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies whether to show the RemoteApp program in the RD Web Access server.
  final pulumi.Input<bool?>? showInPortal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGroupName': applicationGroupName,
      'applicationName': ?applicationName,
      'applicationType': ?applicationType,
      'commandLineArguments': ?commandLineArguments,
      'commandLineSetting': commandLineSetting,
      'description': ?description,
      'filePath': ?filePath,
      'friendlyName': ?friendlyName,
      'iconIndex': ?iconIndex,
      'iconPath': ?iconPath,
      'msixPackageApplicationId': ?msixPackageApplicationId,
      'msixPackageFamilyName': ?msixPackageFamilyName,
      'resourceGroupName': resourceGroupName,
      'showInPortal': ?showInPortal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGroupName: pulumi.decodeInput(
        map['applicationGroupName'],
        pulumi.decodeString,
      ),
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      applicationType: pulumi.decodeOptionalInput(
        map['applicationType'],
        (value) => value,
      ),
      commandLineArguments: pulumi.decodeOptionalInput(
        map['commandLineArguments'],
        pulumi.decodeString,
      ),
      commandLineSetting: pulumi.decodeInput(
        map['commandLineSetting'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      iconIndex: pulumi.decodeOptionalInput(map['iconIndex'], pulumi.decodeInt),
      iconPath: pulumi.decodeOptionalInput(
        map['iconPath'],
        pulumi.decodeString,
      ),
      msixPackageApplicationId: pulumi.decodeOptionalInput(
        map['msixPackageApplicationId'],
        pulumi.decodeString,
      ),
      msixPackageFamilyName: pulumi.decodeOptionalInput(
        map['msixPackageFamilyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      showInPortal: pulumi.decodeOptionalInput(
        map['showInPortal'],
        pulumi.decodeBool,
      ),
    );
  }
}
