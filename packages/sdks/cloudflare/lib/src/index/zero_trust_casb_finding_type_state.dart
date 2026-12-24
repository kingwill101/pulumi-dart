// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_finding_type_category.dart';

/// Input properties used for looking up and filtering ZeroTrustCasbFindingType resources.
class const ZeroTrustCasbFindingTypeState({
  final pulumi.Input<String?>? accountId,

  /// When true, this finding type applies to every current and future integration of the vendor.
  final pulumi.Input<bool?>? appliesToAllIntegrations,

  /// Asset class this finding type applies to (PascalCase, e.g. GoogleWorkspaceFile)
  final pulumi.Input<String?>? assetClass,

  /// Canonical vendor enum for the platform whose assets this finding type evaluates.
  /// Available values: "ANTHROPIC", "AWS", "BITBUCKET", "BOX", "CONFLUENCE", "DROPBOX", "GITHUB", "GOOGLE*CLOUD*PLATFORM", "GOOGLE_WORKSPACE", "JIRA", "MICROSOFT", "OPENAI", "SALESFORCE", "SERVICENOW", "SLACK", "ZOOM".
  final pulumi.Input<String?>? assetVendor,

  /// Category information for a finding.
  final pulumi.Input<ZeroTrustCasbFindingTypeCategory?>? category,

  /// Timestamp when the finding type was created.
  final pulumi.Input<String?>? createdAt,

  /// Human-readable description of the finding type. Cannot be empty. Maximum 4096 characters.
  final pulumi.Input<String?>? description,

  /// Rego expression body for the policy. `package cloudflare.casb.custom` and `import rego.v1` are added automatically. Do not include package or import declarations. This field cannot be changed after creation. Maximum 4096 characters.
  final pulumi.Input<String?>? expression,

  /// Required and non-empty when applies*to*all_integrations is false; omit when it is true.
  final pulumi.Input<List<String>?>? integrationIds,

  /// Number of currently active finding instances across the account's integrations. Zero when none have been detected.
  final pulumi.Input<int?>? matchCount,

  /// Human-readable name for the finding type. Maximum 256 characters.
  final pulumi.Input<String?>? name,

  /// Whether the finding type is system-managed or customer-created.
  /// Available values: "system", "custom".
  final pulumi.Input<String?>? origin,

  /// Whether evaluation of this finding type is suspended by an operator. Present only when true.
  final pulumi.Input<bool?>? quarantined,

  /// Default severity used when no integration-specific severity override exists.
  /// Available values: "Critical", "High", "Medium", "Low".
  final pulumi.Input<String?>? severity,

  /// Timestamp when the finding type was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// The SaaS/Cloud vendor of the platform with which the finding is associated.
  final pulumi.Input<String?>? vendor,

  /// Current version of the finding type. Incremented on each update.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appliesToAllIntegrations': ?appliesToAllIntegrations,
      'assetClass': ?assetClass,
      'assetVendor': ?assetVendor,
      'category':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbFindingTypeCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'description': ?description,
      'expression': ?expression,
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      appliesToAllIntegrations: pulumi.decodeOptionalInput(
        map['appliesToAllIntegrations'],
        pulumi.decodeBool,
      ),
      assetClass: pulumi.decodeOptionalInput(
        map['assetClass'],
        pulumi.decodeString,
      ),
      assetVendor: pulumi.decodeOptionalInput(
        map['assetVendor'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptionalObjectInput(
        map['category'],
        ZeroTrustCasbFindingTypeCategory.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      integrationIds: pulumi.decodeOptionalInput(
        map['integrationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchCount: pulumi.decodeOptionalInput(
        map['matchCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      origin: pulumi.decodeOptionalInput(map['origin'], pulumi.decodeString),
      quarantined: pulumi.decodeOptionalInput(
        map['quarantined'],
        pulumi.decodeBool,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
