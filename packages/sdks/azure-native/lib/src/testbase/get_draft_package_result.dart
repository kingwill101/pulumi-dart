// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'draft_package_intune_app_metadata_response.dart';
import 'first_party_app_definition_response.dart';
import 'gallery_app_definition_response.dart';
import 'highlighted_file_response.dart';
import 'inplace_upgrade_osinfo_response.dart';
import 'intune_enrollment_metadata_response.dart';
import 'system_data_response.dart';
import 'tab_state_response.dart';
import 'target_osinfo_response.dart';
import 'test_response.dart';

/// Result data returned by getDraftPackage.
class GetDraftPackageResult {
  /// The name of the app file.
  final String? appFileName;

  /// Application name
  final String? applicationName;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Comments added by user.
  final String? comments;

  /// The relative path of the folder hosting package files.
  final String? draftPackagePath;

  /// Specifies whether this draft package is used to edit a package.
  final bool? editPackage;

  /// The executable launch command for script auto-fill. Will be used to run the application.
  final String? executableLaunchCommand;

  /// The list of first party applications to test along with user application.
  final List<FirstPartyAppDefinitionResponse>? firstPartyApps;

  /// The flighting ring for feature update.
  final String? flightingRing;

  /// The list of gallery apps to test along with user application.
  final List<GalleryAppDefinitionResponse>? galleryApps;

  /// The highlight files in the package.
  final List<HighlightedFileResponse>? highlightedFiles;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Specifies the baseline os and target os for inplace upgrade.
  final InplaceUpgradeOSInfoResponse? inplaceUpgradeOSPair;

  /// The metadata of Intune enrollment.
  final IntuneEnrollmentMetadataResponse? intuneEnrollmentMetadata;

  /// Metadata used to generate draft package folder and scripts.
  final DraftPackageIntuneAppMetadataResponse? intuneMetadata;

  /// The UTC timestamp when the package was last modified.
  final String? lastModifiedTime;

  /// The name of the resource
  final String? name;

  /// Specifies the package id from which the draft package copied.
  final String? packageId;

  /// Tags of the package to be created.
  final Map<String, String>? packageTags;

  /// The process name for script auto-fill. Will be used to identify the application process.
  final String? processName;

  /// The provisioning state of the resource.
  final String? provisioningState;

  /// The source type.
  final String? sourceType;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Tab state.
  final TabStateResponse? tabState;

  /// Specifies the target OSs of specific OS Update types.
  final List<TargetOSInfoResponse>? targetOSList;

  /// OOB, functional or flow driven. Mapped to the data in 'tests' property.
  final List<String>? testTypes;

  /// The detailed test information.
  final List<TestResponse>? tests;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Indicates whether user choose to enable script auto-fill.
  final bool? useAutofill;

  /// Specifies whether a sample package should be used instead of the one uploaded by the user.
  final bool? useSample;

  /// Application version
  final String? version;

  /// The relative path for a temporarily folder for package creation work.
  final String? workingPath;

  /// Creates a new [GetDraftPackageResult].
  /// [appFileName] The name of the app file.
  /// [applicationName] Application name
  /// [azureApiVersion] The Azure API version of the resource.
  /// [comments] Comments added by user.
  /// [draftPackagePath] The relative path of the folder hosting package files.
  /// [editPackage] Specifies whether this draft package is used to edit a package.
  /// [executableLaunchCommand] The executable launch command for script auto-fill. Will be used to run the application.
  /// [firstPartyApps] The list of first party applications to test along with user application.
  /// [flightingRing] The flighting ring for feature update.
  /// [galleryApps] The list of gallery apps to test along with user application.
  /// [highlightedFiles] The highlight files in the package.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [inplaceUpgradeOSPair] Specifies the baseline os and target os for inplace upgrade.
  /// [intuneEnrollmentMetadata] The metadata of Intune enrollment.
  /// [intuneMetadata] Metadata used to generate draft package folder and scripts.
  /// [lastModifiedTime] The UTC timestamp when the package was last modified.
  /// [name] The name of the resource
  /// [packageId] Specifies the package id from which the draft package copied.
  /// [packageTags] Tags of the package to be created.
  /// [processName] The process name for script auto-fill. Will be used to identify the application process.
  /// [provisioningState] The provisioning state of the resource.
  /// [sourceType] The source type.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tabState] Tab state.
  /// [targetOSList] Specifies the target OSs of specific OS Update types.
  /// [testTypes] OOB, functional or flow driven. Mapped to the data in 'tests' property.
  /// [tests] The detailed test information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [useAutofill] Indicates whether user choose to enable script auto-fill.
  /// [useSample] Specifies whether a sample package should be used instead of the one uploaded by the user.
  /// [version] Application version
  /// [workingPath] The relative path for a temporarily folder for package creation work.
  new({
    this.appFileName,
    this.applicationName,
    this.azureApiVersion,
    this.comments,
    this.draftPackagePath,
    bool? editPackage,
    this.executableLaunchCommand,
    this.firstPartyApps,
    this.flightingRing,
    this.galleryApps,
    this.highlightedFiles,
    this.id,
    this.inplaceUpgradeOSPair,
    this.intuneEnrollmentMetadata,
    this.intuneMetadata,
    this.lastModifiedTime,
    this.name,
    this.packageId,
    this.packageTags,
    this.processName,
    this.provisioningState,
    String? sourceType,
    this.systemData,
    this.tabState,
    this.targetOSList,
    this.testTypes,
    this.tests,
    this.type,
    this.useAutofill,
    this.useSample,
    this.version,
    this.workingPath,
  }) : editPackage = editPackage ?? false,
       sourceType = sourceType ?? 'Native';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appFileName': ?appFileName,
      'applicationName': ?applicationName,
      'azureApiVersion': ?azureApiVersion,
      'comments': ?comments,
      'draftPackagePath': ?draftPackagePath,
      'editPackage': ?editPackage,
      'executableLaunchCommand': ?executableLaunchCommand,
      'firstPartyApps': ?switch (firstPartyApps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FirstPartyAppDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'flightingRing': ?flightingRing,
      'galleryApps': ?switch (galleryApps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GalleryAppDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'highlightedFiles': ?switch (highlightedFiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            HighlightedFileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'inplaceUpgradeOSPair': ?inplaceUpgradeOSPair?.toMap(),
      'intuneEnrollmentMetadata': ?intuneEnrollmentMetadata?.toMap(),
      'intuneMetadata': ?intuneMetadata?.toMap(),
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'packageId': ?packageId,
      'packageTags': ?packageTags,
      'processName': ?processName,
      'provisioningState': ?provisioningState,
      'sourceType': ?sourceType,
      'systemData': ?systemData?.toMap(),
      'tabState': ?tabState?.toMap(),
      'targetOSList': ?switch (targetOSList) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TargetOSInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'testTypes': ?testTypes,
      'tests': ?switch (tests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TestResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
      'useAutofill': ?useAutofill,
      'useSample': ?useSample,
      'version': ?version,
      'workingPath': ?workingPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appFileName: pulumi.decodeOptional(
        map['appFileName'],
        pulumi.decodeString,
      ),
      applicationName: pulumi.decodeOptional(
        map['applicationName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      comments: pulumi.decodeOptional(map['comments'], pulumi.decodeString),
      draftPackagePath: pulumi.decodeOptional(
        map['draftPackagePath'],
        pulumi.decodeString,
      ),
      editPackage: pulumi.decodeOptional(map['editPackage'], pulumi.decodeBool),
      executableLaunchCommand: pulumi.decodeOptional(
        map['executableLaunchCommand'],
        pulumi.decodeString,
      ),
      firstPartyApps: pulumi.decodeOptional(
        map['firstPartyApps'],
        (value) => pulumi.decodeObjectList(
          value,
          FirstPartyAppDefinitionResponse.fromMap,
        ),
      ),
      flightingRing: pulumi.decodeOptional(
        map['flightingRing'],
        pulumi.decodeString,
      ),
      galleryApps: pulumi.decodeOptional(
        map['galleryApps'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryAppDefinitionResponse.fromMap,
        ),
      ),
      highlightedFiles: pulumi.decodeOptional(
        map['highlightedFiles'],
        (value) =>
            pulumi.decodeObjectList(value, HighlightedFileResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inplaceUpgradeOSPair: pulumi.decodeNullableObject(
        map['inplaceUpgradeOSPair'],
        InplaceUpgradeOSInfoResponse.fromMap,
      ),
      intuneEnrollmentMetadata: pulumi.decodeNullableObject(
        map['intuneEnrollmentMetadata'],
        IntuneEnrollmentMetadataResponse.fromMap,
      ),
      intuneMetadata: pulumi.decodeNullableObject(
        map['intuneMetadata'],
        DraftPackageIntuneAppMetadataResponse.fromMap,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageId: pulumi.decodeOptional(map['packageId'], pulumi.decodeString),
      packageTags: pulumi.decodeOptional(
        map['packageTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      processName: pulumi.decodeOptional(
        map['processName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tabState: pulumi.decodeNullableObject(
        map['tabState'],
        TabStateResponse.fromMap,
      ),
      targetOSList: pulumi.decodeOptional(
        map['targetOSList'],
        (value) => pulumi.decodeObjectList(value, TargetOSInfoResponse.fromMap),
      ),
      testTypes: pulumi.decodeOptional(
        map['testTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tests: pulumi.decodeOptional(
        map['tests'],
        (value) => pulumi.decodeObjectList(value, TestResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useAutofill: pulumi.decodeOptional(map['useAutofill'], pulumi.decodeBool),
      useSample: pulumi.decodeOptional(map['useSample'], pulumi.decodeBool),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      workingPath: pulumi.decodeOptional(
        map['workingPath'],
        pulumi.decodeString,
      ),
    );
  }
}
