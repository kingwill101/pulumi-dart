// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getApplication.
class const GetApplicationResult({
  /// Resource Type of Application.
  final String? applicationType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Command Line Arguments for Application.
  final String? commandLineArguments,

  /// Specifies whether this published application can be launched with command line arguments provided by the client, command line arguments specified at publish time, or no command line arguments at all.
  final String? commandLineSetting,

  /// Description of Application.
  final String? description,

  /// Specifies a path for the executable file for the application.
  final String? filePath,

  /// Friendly name of Application.
  final String? friendlyName,

  /// the icon a 64 bit string as a byte array.
  final String? iconContent,

  /// Hash of the icon.
  final String? iconHash,

  /// Index of the icon.
  final int? iconIndex,

  /// Path to icon.
  final String? iconPath,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Specifies the package application Id for MSIX applications
  final String? msixPackageApplicationId,

  /// Specifies the package family name for MSIX applications
  final String? msixPackageFamilyName,

  /// The name of the resource
  final String? name,

  /// ObjectId of Application. (internal use)
  final String? objectId,

  /// Specifies whether to show the RemoteApp program in the RD Web Access server.
  final bool? showInPortal,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationType': ?applicationType,
      'azureApiVersion': ?azureApiVersion,
      'commandLineArguments': ?commandLineArguments,
      'commandLineSetting': ?commandLineSetting,
      'description': ?description,
      'filePath': ?filePath,
      'friendlyName': ?friendlyName,
      'iconContent': ?iconContent,
      'iconHash': ?iconHash,
      'iconIndex': ?iconIndex,
      'iconPath': ?iconPath,
      'id': ?id,
      'msixPackageApplicationId': ?msixPackageApplicationId,
      'msixPackageFamilyName': ?msixPackageFamilyName,
      'name': ?name,
      'objectId': ?objectId,
      'showInPortal': ?showInPortal,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationType: pulumi.decodeOptional(
        map['applicationType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      commandLineArguments: pulumi.decodeOptional(
        map['commandLineArguments'],
        pulumi.decodeString,
      ),
      commandLineSetting: pulumi.decodeOptional(
        map['commandLineSetting'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptional(map['filePath'], pulumi.decodeString),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      iconContent: pulumi.decodeOptional(
        map['iconContent'],
        pulumi.decodeString,
      ),
      iconHash: pulumi.decodeOptional(map['iconHash'], pulumi.decodeString),
      iconIndex: pulumi.decodeOptional(map['iconIndex'], pulumi.decodeInt),
      iconPath: pulumi.decodeOptional(map['iconPath'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      msixPackageApplicationId: pulumi.decodeOptional(
        map['msixPackageApplicationId'],
        pulumi.decodeString,
      ),
      msixPackageFamilyName: pulumi.decodeOptional(
        map['msixPackageFamilyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      showInPortal: pulumi.decodeOptional(
        map['showInPortal'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
