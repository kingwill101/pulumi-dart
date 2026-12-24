// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'first_party_app_definition.dart';
import 'inplace_upgrade_osinfo.dart';
import 'intune_enrollment_metadata.dart';
import 'target_osinfo.dart';
import 'test.dart';

/// {@template pulumi_testbase_package_args_doc}
/// The set of arguments for Package.
/// {@endtemplate}
/// {@macro pulumi_testbase_package_args_doc}
class const PackageArgs({
  /// Application name
  required final pulumi.Input<String> applicationName,

  /// The file path of the package.
  final pulumi.Input<String?>? blobPath,

  /// The id of draft package. Used to create or update this package from a draft package.
  final pulumi.Input<String?>? draftPackageId,

  /// The list of first party applications to test along with user application.
  final pulumi.Input<List<FirstPartyAppDefinition>?>? firstPartyApps,

  /// The flighting ring for feature update.
  final pulumi.Input<String?>? flightingRing,

  /// Specifies the baseline os and target os for inplace upgrade.
  final pulumi.Input<InplaceUpgradeOSInfo?>? inplaceUpgradeOSPair,

  /// The metadata of Intune enrollment.
  final pulumi.Input<IntuneEnrollmentMetadata?>? intuneEnrollmentMetadata,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource name of the Test Base Package.
  final pulumi.Input<String?>? packageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the target OSs of specific OS Update types.
  final pulumi.Input<List<TargetOSInfo>?>? targetOSList,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,

  /// The detailed test information.
  final pulumi.Input<List<Test>?>? tests,

  /// Application version
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'blobPath': ?blobPath,
      'draftPackageId': ?draftPackageId,
      'firstPartyApps':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirstPartyAppDefinition>,
            List<Map<String, dynamic>>
          >(
            firstPartyApps,
            (value) =>
                pulumi.Input.encodeList<
                  FirstPartyAppDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'flightingRing': ?flightingRing,
      'inplaceUpgradeOSPair':
          ?pulumi.Input.mapOptionalInputValue<
            InplaceUpgradeOSInfo,
            Map<String, dynamic>
          >(inplaceUpgradeOSPair, (value) => value.toMap()),
      'intuneEnrollmentMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            IntuneEnrollmentMetadata,
            Map<String, dynamic>
          >(intuneEnrollmentMetadata, (value) => value.toMap()),
      'location': ?location,
      'packageName': ?packageName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'targetOSList':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetOSInfo>,
            List<Map<String, dynamic>>
          >(
            targetOSList,
            (value) =>
                pulumi.Input.encodeList<TargetOSInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'testBaseAccountName': testBaseAccountName,
      'tests':
          ?pulumi.Input.mapOptionalInputValue<
            List<Test>,
            List<Map<String, dynamic>>
          >(
            tests,
            (value) => pulumi.Input.encodeList<Test, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      blobPath: pulumi.decodeOptionalInput(
        map['blobPath'],
        pulumi.decodeString,
      ),
      draftPackageId: pulumi.decodeOptionalInput(
        map['draftPackageId'],
        pulumi.decodeString,
      ),
      firstPartyApps: pulumi.decodeOptionalInput(
        map['firstPartyApps'],
        (value) =>
            pulumi.decodeObjectList(value, FirstPartyAppDefinition.fromMap),
      ),
      flightingRing: pulumi.decodeOptionalInput(
        map['flightingRing'],
        pulumi.decodeString,
      ),
      inplaceUpgradeOSPair: pulumi.decodeOptionalObjectInput(
        map['inplaceUpgradeOSPair'],
        InplaceUpgradeOSInfo.fromMap,
      ),
      intuneEnrollmentMetadata: pulumi.decodeOptionalObjectInput(
        map['intuneEnrollmentMetadata'],
        IntuneEnrollmentMetadata.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetOSList: pulumi.decodeOptionalInput(
        map['targetOSList'],
        (value) => pulumi.decodeObjectList(value, TargetOSInfo.fromMap),
      ),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
      tests: pulumi.decodeOptionalInput(
        map['tests'],
        (value) => pulumi.decodeObjectList(value, Test.fromMap),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
