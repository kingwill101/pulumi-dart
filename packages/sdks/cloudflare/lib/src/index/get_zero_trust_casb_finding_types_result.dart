// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_finding_types_result_category.dart';

class const GetZeroTrustCasbFindingTypesResult({
  /// Whether this finding type applies to every current and future integration of the vendor.
  required final pulumi.Input<bool> appliesToAllIntegrations,

  /// Asset class the finding type's policy evaluates.
  required final pulumi.Input<String> assetClass,

  /// Canonical vendor enum value.
  /// Available values: "ANTHROPIC", "AWS", "BITBUCKET", "BOX", "CONFLUENCE", "DROPBOX", "GITHUB", "GOOGLE*CLOUD*PLATFORM", "GOOGLE_WORKSPACE", "JIRA", "MICROSOFT", "OPENAI", "SALESFORCE", "SERVICENOW", "SLACK", "ZOOM".
  required final pulumi.Input<String> assetVendor,

  /// Category information for a finding.
  required final pulumi.Input<GetZeroTrustCasbFindingTypesResultCategory>
  category,

  /// Timestamp when the finding type was created.
  required final pulumi.Input<String> createdAt,

  /// Detailed description of the finding.
  required final pulumi.Input<String> description,

  /// Rego expression backing this finding type. For custom finding types, generated package and import declarations are omitted. System expressions are returned unchanged.
  required final pulumi.Input<String> expression,

  /// The unique identifier of the finding.
  required final pulumi.Input<String> id,

  /// Integrations this finding type applies to when applies*to*all_integrations is false.
  required final pulumi.Input<List<String>> integrationIds,

  /// Number of currently active finding instances across the account's integrations. Zero when none have been detected.
  required final pulumi.Input<int> matchCount,

  /// The name of the finding.
  required final pulumi.Input<String> name,

  /// Whether the finding type is system-managed or customer-created.
  /// Available values: "system", "custom".
  required final pulumi.Input<String> origin,

  /// Whether evaluation of this finding type is suspended by an operator. Present only when true.
  required final pulumi.Input<bool> quarantined,

  /// Default severity used when no integration-specific severity override exists.
  /// Available values: "Critical", "High", "Medium", "Low".
  required final pulumi.Input<String> severity,

  /// Timestamp when the finding type was last updated.
  required final pulumi.Input<String> updatedAt,

  /// The SaaS/Cloud vendor of the platform with which the finding is associated.
  required final pulumi.Input<String> vendor,

  /// Current version of the finding type. Incremented on each update.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToAllIntegrations': appliesToAllIntegrations,
      'assetClass': assetClass,
      'assetVendor': assetVendor,
      'category':
          pulumi.Input.mapInputValue<
            GetZeroTrustCasbFindingTypesResultCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
      'createdAt': createdAt,
      'description': description,
      'expression': expression,
      'id': id,
      'integrationIds': integrationIds,
      'matchCount': matchCount,
      'name': name,
      'origin': origin,
      'quarantined': quarantined,
      'severity': severity,
      'updatedAt': updatedAt,
      'vendor': vendor,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToAllIntegrations: pulumi.decodeInput(
        map['appliesToAllIntegrations'],
        pulumi.decodeBool,
      ),
      assetClass: pulumi.decodeInput(map['assetClass'], pulumi.decodeString),
      assetVendor: pulumi.decodeInput(map['assetVendor'], pulumi.decodeString),
      category: pulumi.decodeObjectInput(
        map['category'],
        GetZeroTrustCasbFindingTypesResultCategory.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      integrationIds: pulumi.decodeInput(
        map['integrationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchCount: pulumi.decodeInput(map['matchCount'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      origin: pulumi.decodeInput(map['origin'], pulumi.decodeString),
      quarantined: pulumi.decodeInput(map['quarantined'], pulumi.decodeBool),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      vendor: pulumi.decodeInput(map['vendor'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
