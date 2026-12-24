// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_posture_rule_input_locations.dart';

class const GetZeroTrustDevicePostureRuleInput({
  /// The Number of active threats.
  required final pulumi.Input<double> activeThreats,

  /// The set of Kolide device authentication states that pass the posture check. Device must match one of the specified states.
  required final pulumi.Input<List<String>> authStates,

  /// UUID of Cloudflare managed certificate.
  required final pulumi.Input<String> certificateId,

  /// List of volume names to be checked for encryption.
  required final pulumi.Input<List<String>> checkDisks,

  /// Confirm the certificate was not imported from another device. We recommend keeping this enabled unless the certificate was deployed without a private key.
  required final pulumi.Input<bool> checkPrivateKey,

  /// Common Name that is protected by the certificate.
  required final pulumi.Input<String> cn,

  /// Compliance Status.
  /// Available values: "compliant", "noncompliant", "unknown", "notapplicable", "ingraceperiod", "error", "conflict", "configmanager".
  required final pulumi.Input<String> complianceStatus,

  /// Posture Integration ID.
  required final pulumi.Input<String> connectionId,

  /// Count Operator.
  /// Available values: "&lt;", "&lt;=", "&gt;", "&gt;=", "==".
  required final pulumi.Input<String> countOperator,

  /// Domain.
  required final pulumi.Input<String> domain,

  /// For more details on eid last seen, refer to the Tanium documentation.
  required final pulumi.Input<String> eidLastSeen,

  /// Whether the rule is enabled. This is a computed, read-only value. It is false for deprecated Kolide posture rules that still use the issueCount input, and true otherwise.
  required final pulumi.Input<bool> enabled,

  /// Whether or not file exists.
  required final pulumi.Input<bool> exists,

  /// List of values indicating purposes for which the certificate public key can be used.
  required final pulumi.Input<List<String>> extendedKeyUsages,

  /// API UUID.
  required final pulumi.Input<String> id,

  /// Whether device is infected.
  required final pulumi.Input<bool> infected,

  /// Whether device is active.
  required final pulumi.Input<bool> isActive,

  /// The Number of Issues.
  required final pulumi.Input<String> issueCount,

  /// For more details on last seen, please refer to the Crowdstrike documentation.
  required final pulumi.Input<String> lastSeen,
  required final pulumi.Input<GetZeroTrustDevicePostureRuleInputLocations>
  locations,

  /// Network status of device.
  /// Available values: "connected", "disconnected", "disconnecting", "connecting".
  required final pulumi.Input<String> networkStatus,

  /// Operating system.
  ///
  /// Operating System.
  /// Available values: "windows", "linux", "mac", "android", "ios", "chromeos".
  required final pulumi.Input<String> operatingSystem,

  /// Agent operational state.
  /// Available values: "na", "partiallyDisabled", "autoFullyDisabled", "fullyDisabled", "autoPartiallyDisabled", "disabledError", "dbCorruption".
  required final pulumi.Input<String> operationalState,

  /// Operator.
  ///
  /// Operator to evaluate riskLevel or eid_last_seen.
  /// Available values: "&lt;", "&lt;=", "&gt;", "&gt;=", "==".
  required final pulumi.Input<String> operator,

  /// Os Version.
  required final pulumi.Input<String> os,

  /// Operating System Distribution Name (linux only).
  required final pulumi.Input<String> osDistroName,

  /// Version of OS Distribution (linux only).
  required final pulumi.Input<String> osDistroRevision,

  /// Additional operating system version details. For Windows, the UBR (Update Build Revision). For Mac or iOS, the Product Version Extra. For Linux, the distribution name and version.
  required final pulumi.Input<String> osVersionExtra,

  /// Overall.
  required final pulumi.Input<String> overall,

  /// File path.
  ///
  /// Path for the application.
  required final pulumi.Input<String> path,

  /// Whether to check all disks for encryption.
  required final pulumi.Input<bool> requireAll,

  /// For more details on risk level, refer to the Tanium documentation.
  /// Available values: "low", "medium", "high", "critical".
  required final pulumi.Input<String> riskLevel,

  /// A value between 0-100 assigned to devices set by the 3rd party posture provider.
  required final pulumi.Input<double> score,

  /// Score Operator.
  /// Available values: "&lt;", "&lt;=", "&gt;", "&gt;=", "==".
  required final pulumi.Input<String> scoreOperator,

  /// SensorConfig.
  required final pulumi.Input<String> sensorConfig,

  /// SHA-256.
  required final pulumi.Input<String> sha256,

  /// For more details on state, please refer to the Crowdstrike documentation.
  /// Available values: "online", "offline", "unknown".
  required final pulumi.Input<String> state,

  /// List of certificate Subject Alternative Names.
  required final pulumi.Input<List<String>> subjectAlternativeNames,

  /// Signing certificate thumbprint.
  required final pulumi.Input<String> thumbprint,

  /// For more details on total score, refer to the Tanium documentation.
  required final pulumi.Input<double> totalScore,

  /// Number of days that the antivirus should be updated within.
  required final pulumi.Input<double> updateWindowDays,

  /// Version of OS.
  ///
  /// Version.
  required final pulumi.Input<String> version,

  /// Version Operator.
  /// Available values: "&lt;", "&lt;=", "&gt;", "&gt;=", "==".
  required final pulumi.Input<String> versionOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeThreats': activeThreats,
      'authStates': authStates,
      'certificateId': certificateId,
      'checkDisks': checkDisks,
      'checkPrivateKey': checkPrivateKey,
      'cn': cn,
      'complianceStatus': complianceStatus,
      'connectionId': connectionId,
      'countOperator': countOperator,
      'domain': domain,
      'eidLastSeen': eidLastSeen,
      'enabled': enabled,
      'exists': exists,
      'extendedKeyUsages': extendedKeyUsages,
      'id': id,
      'infected': infected,
      'isActive': isActive,
      'issueCount': issueCount,
      'lastSeen': lastSeen,
      'locations':
          pulumi.Input.mapInputValue<
            GetZeroTrustDevicePostureRuleInputLocations,
            Map<String, dynamic>
          >(locations, (value) => value.toMap()),
      'networkStatus': networkStatus,
      'operatingSystem': operatingSystem,
      'operationalState': operationalState,
      'operator': operator,
      'os': os,
      'osDistroName': osDistroName,
      'osDistroRevision': osDistroRevision,
      'osVersionExtra': osVersionExtra,
      'overall': overall,
      'path': path,
      'requireAll': requireAll,
      'riskLevel': riskLevel,
      'score': score,
      'scoreOperator': scoreOperator,
      'sensorConfig': sensorConfig,
      'sha256': sha256,
      'state': state,
      'subjectAlternativeNames': subjectAlternativeNames,
      'thumbprint': thumbprint,
      'totalScore': totalScore,
      'updateWindowDays': updateWindowDays,
      'version': version,
      'versionOperator': versionOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeThreats: pulumi.decodeInput(
        map['activeThreats'],
        pulumi.decodeNumber,
      ),
      authStates: pulumi.decodeInput(
        map['authStates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      checkDisks: pulumi.decodeInput(
        map['checkDisks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      checkPrivateKey: pulumi.decodeInput(
        map['checkPrivateKey'],
        pulumi.decodeBool,
      ),
      cn: pulumi.decodeInput(map['cn'], pulumi.decodeString),
      complianceStatus: pulumi.decodeInput(
        map['complianceStatus'],
        pulumi.decodeString,
      ),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      countOperator: pulumi.decodeInput(
        map['countOperator'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      eidLastSeen: pulumi.decodeInput(map['eidLastSeen'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      exists: pulumi.decodeInput(map['exists'], pulumi.decodeBool),
      extendedKeyUsages: pulumi.decodeInput(
        map['extendedKeyUsages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      infected: pulumi.decodeInput(map['infected'], pulumi.decodeBool),
      isActive: pulumi.decodeInput(map['isActive'], pulumi.decodeBool),
      issueCount: pulumi.decodeInput(map['issueCount'], pulumi.decodeString),
      lastSeen: pulumi.decodeInput(map['lastSeen'], pulumi.decodeString),
      locations: pulumi.decodeObjectInput(
        map['locations'],
        GetZeroTrustDevicePostureRuleInputLocations.fromMap,
      ),
      networkStatus: pulumi.decodeInput(
        map['networkStatus'],
        pulumi.decodeString,
      ),
      operatingSystem: pulumi.decodeInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      operationalState: pulumi.decodeInput(
        map['operationalState'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      os: pulumi.decodeInput(map['os'], pulumi.decodeString),
      osDistroName: pulumi.decodeInput(
        map['osDistroName'],
        pulumi.decodeString,
      ),
      osDistroRevision: pulumi.decodeInput(
        map['osDistroRevision'],
        pulumi.decodeString,
      ),
      osVersionExtra: pulumi.decodeInput(
        map['osVersionExtra'],
        pulumi.decodeString,
      ),
      overall: pulumi.decodeInput(map['overall'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      requireAll: pulumi.decodeInput(map['requireAll'], pulumi.decodeBool),
      riskLevel: pulumi.decodeInput(map['riskLevel'], pulumi.decodeString),
      score: pulumi.decodeInput(map['score'], pulumi.decodeNumber),
      scoreOperator: pulumi.decodeInput(
        map['scoreOperator'],
        pulumi.decodeString,
      ),
      sensorConfig: pulumi.decodeInput(
        map['sensorConfig'],
        pulumi.decodeString,
      ),
      sha256: pulumi.decodeInput(map['sha256'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      totalScore: pulumi.decodeInput(map['totalScore'], pulumi.decodeNumber),
      updateWindowDays: pulumi.decodeInput(
        map['updateWindowDays'],
        pulumi.decodeNumber,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      versionOperator: pulumi.decodeInput(
        map['versionOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
