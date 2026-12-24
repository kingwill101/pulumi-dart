// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Metadata of a single Intune App.
class const DraftPackageIntuneAppMetadataItemResponse({
  /// Intune app id.
  final pulumi.Input<String?>? appId,

  /// Intune app name.
  final pulumi.Input<String?>? appName,

  /// Creation date of the app.
  final pulumi.Input<String?>? createDate,

  /// Ids of dependency apps.
  final pulumi.Input<List<String>?>? dependencyIds,

  /// Count of dependency apps.
  final pulumi.Input<int?>? dependentAppCount,

  /// Description of the app.
  final pulumi.Input<String?>? description,

  /// Expected exit codes returned from Intune App.
  final pulumi.Input<List<String>?>? expectedExitCodes,

  /// Install command.
  final pulumi.Input<String?>? installCommand,

  /// last processed time tickets.
  final pulumi.Input<double?>? lastProcessed,

  /// Minimum supported OS. The OS version must be greater than this version to run this app.
  final pulumi.Input<String?>? minimumSupportedOS,

  /// Owner of the app.
  final pulumi.Input<String?>? owner,

  /// Publisher of the app.
  final pulumi.Input<String?>? publisher,

  /// Setup file path.
  final pulumi.Input<String?>? setupFile,

  /// Extract status.
  final pulumi.Input<String?>? status,

  /// Uninstall command.
  final pulumi.Input<String?>? uninstallCommand,

  /// Intune app version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'appName': ?appName,
      'createDate': ?createDate,
      'dependencyIds': ?dependencyIds,
      'dependentAppCount': ?dependentAppCount,
      'description': ?description,
      'expectedExitCodes': ?expectedExitCodes,
      'installCommand': ?installCommand,
      'lastProcessed': ?lastProcessed,
      'minimumSupportedOS': ?minimumSupportedOS,
      'owner': ?owner,
      'publisher': ?publisher,
      'setupFile': ?setupFile,
      'status': ?status,
      'uninstallCommand': ?uninstallCommand,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      appName: pulumi.decodeOptionalInput(map['appName'], pulumi.decodeString),
      createDate: pulumi.decodeOptionalInput(
        map['createDate'],
        pulumi.decodeString,
      ),
      dependencyIds: pulumi.decodeOptionalInput(
        map['dependencyIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dependentAppCount: pulumi.decodeOptionalInput(
        map['dependentAppCount'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expectedExitCodes: pulumi.decodeOptionalInput(
        map['expectedExitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      installCommand: pulumi.decodeOptionalInput(
        map['installCommand'],
        pulumi.decodeString,
      ),
      lastProcessed: pulumi.decodeOptionalInput(
        map['lastProcessed'],
        pulumi.decodeNumber,
      ),
      minimumSupportedOS: pulumi.decodeOptionalInput(
        map['minimumSupportedOS'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      setupFile: pulumi.decodeOptionalInput(
        map['setupFile'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uninstallCommand: pulumi.decodeOptionalInput(
        map['uninstallCommand'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
