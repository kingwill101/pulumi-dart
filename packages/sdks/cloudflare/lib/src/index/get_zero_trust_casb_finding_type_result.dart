// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_finding_type_category.dart';
import 'get_zero_trust_casb_finding_type_filter.dart';

/// Result data returned by getZeroTrustCasbFindingType.
class const GetZeroTrustCasbFindingTypeResult({
  final String? accountId,

  /// Whether this finding type applies to every current and future integration of the vendor.
  final bool? appliesToAllIntegrations,

  /// Asset class the finding type's policy evaluates.
  final String? assetClass,

  /// Canonical vendor enum value.
  /// Available values: "ANTHROPIC", "AWS", "BITBUCKET", "BOX", "CONFLUENCE", "DROPBOX", "GITHUB", "GOOGLE*CLOUD*PLATFORM", "GOOGLE_WORKSPACE", "JIRA", "MICROSOFT", "OPENAI", "SALESFORCE", "SERVICENOW", "SLACK", "ZOOM".
  final String? assetVendor,

  /// Category information for a finding.
  final GetZeroTrustCasbFindingTypeCategory? category,

  /// Timestamp when the finding type was created.
  final String? createdAt,

  /// Detailed description of the finding.
  final String? description,

  /// Rego expression backing this finding type. For custom finding types, generated package and import declarations are omitted. System expressions are returned unchanged.
  final String? expression,
  final GetZeroTrustCasbFindingTypeFilter? filter,
  final String? findingTypeId,

  /// The ID of this resource.
  final String? id,

  /// Integrations this finding type applies to when applies*to*all_integrations is false.
  final List<String>? integrationIds,

  /// Number of currently active finding instances across the account's integrations. Zero when none have been detected.
  final int? matchCount,

  /// The name of the finding.
  final String? name,

  /// Whether the finding type is system-managed or customer-created.
  /// Available values: "system", "custom".
  final String? origin,

  /// Whether evaluation of this finding type is suspended by an operator. Present only when true.
  final bool? quarantined,

  /// Default severity used when no integration-specific severity override exists.
  /// Available values: "Critical", "High", "Medium", "Low".
  final String? severity,

  /// Timestamp when the finding type was last updated.
  final String? updatedAt,

  /// The SaaS/Cloud vendor of the platform with which the finding is associated.
  final String? vendor,

  /// Current version of the finding type. Incremented on each update.
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appliesToAllIntegrations': ?appliesToAllIntegrations,
      'assetClass': ?assetClass,
      'assetVendor': ?assetVendor,
      'category': ?category?.toMap(),
      'createdAt': ?createdAt,
      'description': ?description,
      'expression': ?expression,
      'filter': ?filter?.toMap(),
      'findingTypeId': ?findingTypeId,
      'id': ?id,
      'integrationIds': ?integrationIds,
      'matchCount': ?matchCount,
      'name': ?name,
      'origin': ?origin,
      'quarantined': ?quarantined,
      'severity': ?severity,
      'updatedAt': ?updatedAt,
      'vendor': ?vendor,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      appliesToAllIntegrations: pulumi.decodeOptional(
        map['appliesToAllIntegrations'],
        pulumi.decodeBool,
      ),
      assetClass: pulumi.decodeOptional(map['assetClass'], pulumi.decodeString),
      assetVendor: pulumi.decodeOptional(
        map['assetVendor'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeNullableObject(
        map['category'],
        GetZeroTrustCasbFindingTypeCategory.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptional(map['expression'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCasbFindingTypeFilter.fromMap,
      ),
      findingTypeId: pulumi.decodeOptional(
        map['findingTypeId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      integrationIds: pulumi.decodeOptional(
        map['integrationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchCount: pulumi.decodeOptional(map['matchCount'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      origin: pulumi.decodeOptional(map['origin'], pulumi.decodeString),
      quarantined: pulumi.decodeOptional(map['quarantined'], pulumi.decodeBool),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      vendor: pulumi.decodeOptional(map['vendor'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
