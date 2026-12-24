// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_posture_rule_input_locations.dart';

class const ZeroTrustDevicePostureRuleInput({
  /// The Number of active threats.
  final pulumi.Input<double?>? activeThreats,

  /// The set of Kolide device authentication states that pass the posture check. Device must match one of the specified states.
  final pulumi.Input<List<String>?>? authStates,

  /// UUID of Cloudflare managed certificate.
  final pulumi.Input<String?>? certificateId,

  /// List of volume names to be checked for encryption.
  final pulumi.Input<List<String>?>? checkDisks,

  /// Confirm the certificate was not imported from another device. We recommend keeping this enabled unless the certificate was deployed without a private key.
  final pulumi.Input<bool?>? checkPrivateKey,

  /// Common Name that is protected by the certificate.
  final pulumi.Input<String?>? cn,

  /// Compliance Status.
  /// Available values: "compliant", "noncompliant", "unknown", "notapplicable", "ingraceperiod", "error", "conflict", "configmanager".
  final pulumi.Input<String?>? complianceStatus,

  /// Posture Integration ID.
  final pulumi.Input<String?>? connectionId,

  /// Count Operator.
  /// Available values: "&lt;", "&lt;=", "&gt;", "&gt;=", "==".
  final pulumi.Input<String?>? countOperator,

  /// Domain.
  final pulumi.Input<String?>? domain,

  /// For more details on eid last seen, refer to the Tanium documentation.
  final pulumi.Input<String?>? eidLastSeen,

  /// Whether the rule is enabled. This is a computed, read-only value. It is false for deprecated Kolide posture rules that still use the issueCount input, and true otherwise.
  final pulumi.Input<bool?>? enabled,

  /// Whether or not file exists.
  final pulumi.Input<bool?>? exists,

  /// List of values indicating purposes for which the certificate public key can be used.
  final pulumi.Input<List<String>?>? extendedKeyUsages,

  /// API UUID.
  final pulumi.Input<String?>? id,

  /// Whether device is infected.
  final pulumi.Input<bool?>? infected,

  /// Whether device is active.
  final pulumi.Input<bool?>? isActive,

  /// The Number of Issues.
  final pulumi.Input<String?>? issueCount,

  /// For more details on last seen, please refer to the Crowdstrike documentation.
  final pulumi.Input<String?>? lastSeen,
  final pulumi.Input<ZeroTrustDevicePostureRuleInputLocations?>? locations,

  /// Network status of device.
  /// Available values: "connected", "disconnected", "disconnecting", "connecting".
  final pulumi.Input<String?>? networkStatus,

  /// Operating system.
  ///
  /// Operating System.
  /// Available values: "windows", "linux", "mac", "android", "ios", "chromeos".
  final pulumi.Input<String?>? operatingSystem,

  /// Agent operational state.
  /// Available values: "na", "partiallyDisabled", "autoFullyDisabled", "fullyDisabled", "autoPartiallyDisabled", "disabledError", "dbCorruption".
  final pulumi.Input<String?>? operationalState,

  /// Operator.
  ///
  /// Operator to evaluate riskLevel or eid_last_seen.
  /// Available values: "&lt;", "&lt;=", "&gt;", "&gt;=", "==".
  final pulumi.Input<String?>? operator,

  /// Os Version.
  final pulumi.Input<String?>? os,

  /// Operating System Distribution Name (linux only).
  final pulumi.Input<String?>? osDistroName,

  /// Version of OS Distribution (linux only).
  final pulumi.Input<String?>? osDistroRevision,

  /// Additional operating system version details. For Windows, the UBR (Update Build Revision). For Mac or iOS, the Product Version Extra. For Linux, the distribution name and version.
  final pulumi.Input<String?>? osVersionExtra,

  /// Overall.
  final pulumi.Input<String?>? overall,

  /// File path.
  ///
  /// Path for the application.
  final pulumi.Input<String?>? path,

  /// Whether to check all disks for encryption.
  final pulumi.Input<bool?>? requireAll,

  /// For more details on risk level, refer to the Tanium documentation.
  /// Available values: "low", "medium", "high", "critical".
  final pulumi.Input<String?>? riskLevel,

  /// A value between 0-100 assigned to devices set by the 3rd party posture provider.
  final pulumi.Input<double?>? score,

  /// Score Operator.
  /// Available values: "&lt;", "&lt;=", "&gt;", "&gt;=", "==".
  final pulumi.Input<String?>? scoreOperator,

  /// SensorConfig.
  final pulumi.Input<String?>? sensorConfig,

  /// SHA-256.
  final pulumi.Input<String?>? sha256,

  /// For more details on state, please refer to the Crowdstrike documentation.
  /// Available values: "online", "offline", "unknown".
  final pulumi.Input<String?>? state,

  /// List of certificate Subject Alternative Names.
  final pulumi.Input<List<String>?>? subjectAlternativeNames,

  /// Signing certificate thumbprint.
  final pulumi.Input<String?>? thumbprint,

  /// For more details on total score, refer to the Tanium documentation.
  final pulumi.Input<double?>? totalScore,

  /// Number of days that the antivirus should be updated within.
  final pulumi.Input<double?>? updateWindowDays,

  /// Version of OS.
  ///
  /// Version.
  final pulumi.Input<String?>? version,

  /// Version Operator.
  /// Available values: "&lt;", "&lt;=", "&gt;", "&gt;=", "==".
  final pulumi.Input<String?>? versionOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeThreats': ?activeThreats,
      'authStates': ?authStates,
      'certificateId': ?certificateId,
      'checkDisks': ?checkDisks,
      'checkPrivateKey': ?checkPrivateKey,
      'cn': ?cn,
      'complianceStatus': ?complianceStatus,
      'connectionId': ?connectionId,
      'countOperator': ?countOperator,
      'domain': ?domain,
      'eidLastSeen': ?eidLastSeen,
      'enabled': ?enabled,
      'exists': ?exists,
      'extendedKeyUsages': ?extendedKeyUsages,
      'id': ?id,
      'infected': ?infected,
      'isActive': ?isActive,
      'issueCount': ?issueCount,
      'lastSeen': ?lastSeen,
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDevicePostureRuleInputLocations,
            Map<String, dynamic>
          >(locations, (value) => value.toMap()),
      'networkStatus': ?networkStatus,
      'operatingSystem': ?operatingSystem,
      'operationalState': ?operationalState,
      'operator': ?operator,
      'os': ?os,
      'osDistroName': ?osDistroName,
      'osDistroRevision': ?osDistroRevision,
      'osVersionExtra': ?osVersionExtra,
      'overall': ?overall,
      'path': ?path,
      'requireAll': ?requireAll,
      'riskLevel': ?riskLevel,
      'score': ?score,
      'scoreOperator': ?scoreOperator,
      'sensorConfig': ?sensorConfig,
      'sha256': ?sha256,
      'state': ?state,
      'subjectAlternativeNames': ?subjectAlternativeNames,
      'thumbprint': ?thumbprint,
      'totalScore': ?totalScore,
      'updateWindowDays': ?updateWindowDays,
      'version': ?version,
      'versionOperator': ?versionOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeThreats: pulumi.decodeOptionalInput(
        map['activeThreats'],
        pulumi.decodeNumber,
      ),
      authStates: pulumi.decodeOptionalInput(
        map['authStates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      checkDisks: pulumi.decodeOptionalInput(
        map['checkDisks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      checkPrivateKey: pulumi.decodeOptionalInput(
        map['checkPrivateKey'],
        pulumi.decodeBool,
      ),
      cn: pulumi.decodeOptionalInput(map['cn'], pulumi.decodeString),
      complianceStatus: pulumi.decodeOptionalInput(
        map['complianceStatus'],
        pulumi.decodeString,
      ),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      countOperator: pulumi.decodeOptionalInput(
        map['countOperator'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      eidLastSeen: pulumi.decodeOptionalInput(
        map['eidLastSeen'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      exists: pulumi.decodeOptionalInput(map['exists'], pulumi.decodeBool),
      extendedKeyUsages: pulumi.decodeOptionalInput(
        map['extendedKeyUsages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      infected: pulumi.decodeOptionalInput(map['infected'], pulumi.decodeBool),
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      issueCount: pulumi.decodeOptionalInput(
        map['issueCount'],
        pulumi.decodeString,
      ),
      lastSeen: pulumi.decodeOptionalInput(
        map['lastSeen'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeOptionalObjectInput(
        map['locations'],
        ZeroTrustDevicePostureRuleInputLocations.fromMap,
      ),
      networkStatus: pulumi.decodeOptionalInput(
        map['networkStatus'],
        pulumi.decodeString,
      ),
      operatingSystem: pulumi.decodeOptionalInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      operationalState: pulumi.decodeOptionalInput(
        map['operationalState'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      os: pulumi.decodeOptionalInput(map['os'], pulumi.decodeString),
      osDistroName: pulumi.decodeOptionalInput(
        map['osDistroName'],
        pulumi.decodeString,
      ),
      osDistroRevision: pulumi.decodeOptionalInput(
        map['osDistroRevision'],
        pulumi.decodeString,
      ),
      osVersionExtra: pulumi.decodeOptionalInput(
        map['osVersionExtra'],
        pulumi.decodeString,
      ),
      overall: pulumi.decodeOptionalInput(map['overall'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      requireAll: pulumi.decodeOptionalInput(
        map['requireAll'],
        pulumi.decodeBool,
      ),
      riskLevel: pulumi.decodeOptionalInput(
        map['riskLevel'],
        pulumi.decodeString,
      ),
      score: pulumi.decodeOptionalInput(map['score'], pulumi.decodeNumber),
      scoreOperator: pulumi.decodeOptionalInput(
        map['scoreOperator'],
        pulumi.decodeString,
      ),
      sensorConfig: pulumi.decodeOptionalInput(
        map['sensorConfig'],
        pulumi.decodeString,
      ),
      sha256: pulumi.decodeOptionalInput(map['sha256'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
      totalScore: pulumi.decodeOptionalInput(
        map['totalScore'],
        pulumi.decodeNumber,
      ),
      updateWindowDays: pulumi.decodeOptionalInput(
        map['updateWindowDays'],
        pulumi.decodeNumber,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      versionOperator: pulumi.decodeOptionalInput(
        map['versionOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
