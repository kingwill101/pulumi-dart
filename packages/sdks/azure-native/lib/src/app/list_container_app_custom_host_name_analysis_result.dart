// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_hostname_analysis_result_response_custom_domain_verification_failure_info.dart';

/// Result data returned by listContainerAppCustomHostNameAnalysis.
class const ListContainerAppCustomHostNameAnalysisResult({
  /// A records visible for this hostname.
  final List<String>? aRecords,

  /// Alternate CName records visible for this hostname.
  final List<String>? alternateCNameRecords,

  /// Alternate TXT records visible for this hostname.
  final List<String>? alternateTxtRecords,

  /// CName records visible for this hostname.
  final List<String>? cNameRecords,

  /// &lt;code&gt;true&lt;/code&gt; if there is a conflict on the Container App's managed environment level custom domain; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? conflictWithEnvironmentCustomDomain,

  /// Name of the conflicting Container App on the Managed Environment if it's within the same subscription.
  final String? conflictingContainerAppResourceId,

  /// Raw failure information if DNS verification fails.
  final CustomHostnameAnalysisResultResponseCustomDomainVerificationFailureInfo?
  customDomainVerificationFailureInfo,

  /// DNS verification test result.
  final String? customDomainVerificationTest,

  /// &lt;code&gt;true&lt;/code&gt; if there is a conflict on the Container App's managed environment; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? hasConflictOnManagedEnvironment,

  /// Host name that was analyzed
  final String? hostName,

  /// &lt;code&gt;true&lt;/code&gt; if hostname is already verified; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? isHostnameAlreadyVerified,

  /// TXT records visible for this hostname.
  final List<String>? txtRecords,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aRecords': ?aRecords,
      'alternateCNameRecords': ?alternateCNameRecords,
      'alternateTxtRecords': ?alternateTxtRecords,
      'cNameRecords': ?cNameRecords,
      'conflictWithEnvironmentCustomDomain':
          ?conflictWithEnvironmentCustomDomain,
      'conflictingContainerAppResourceId': ?conflictingContainerAppResourceId,
      'customDomainVerificationFailureInfo':
          ?customDomainVerificationFailureInfo?.toMap(),
      'customDomainVerificationTest': ?customDomainVerificationTest,
      'hasConflictOnManagedEnvironment': ?hasConflictOnManagedEnvironment,
      'hostName': ?hostName,
      'isHostnameAlreadyVerified': ?isHostnameAlreadyVerified,
      'txtRecords': ?txtRecords,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aRecords: pulumi.decodeOptional(
        map['aRecords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alternateCNameRecords: pulumi.decodeOptional(
        map['alternateCNameRecords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alternateTxtRecords: pulumi.decodeOptional(
        map['alternateTxtRecords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cNameRecords: pulumi.decodeOptional(
        map['cNameRecords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      conflictWithEnvironmentCustomDomain: pulumi.decodeOptional(
        map['conflictWithEnvironmentCustomDomain'],
        pulumi.decodeBool,
      ),
      conflictingContainerAppResourceId: pulumi.decodeOptional(
        map['conflictingContainerAppResourceId'],
        pulumi.decodeString,
      ),
      customDomainVerificationFailureInfo: pulumi.decodeNullableObject(
        map['customDomainVerificationFailureInfo'],
        CustomHostnameAnalysisResultResponseCustomDomainVerificationFailureInfo
            .fromMap,
      ),
      customDomainVerificationTest: pulumi.decodeOptional(
        map['customDomainVerificationTest'],
        pulumi.decodeString,
      ),
      hasConflictOnManagedEnvironment: pulumi.decodeOptional(
        map['hasConflictOnManagedEnvironment'],
        pulumi.decodeBool,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      isHostnameAlreadyVerified: pulumi.decodeOptional(
        map['isHostnameAlreadyVerified'],
        pulumi.decodeBool,
      ),
      txtRecords: pulumi.decodeOptional(
        map['txtRecords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
