// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_casb_finding_type_zero_trust_casb_finding_type_args_doc}
/// The set of arguments for ZeroTrustCasbFindingType.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_casb_finding_type_zero_trust_casb_finding_type_args_doc}
class const ZeroTrustCasbFindingTypeArgs({
  required final pulumi.Input<String> accountId,

  /// When true, this finding type applies to every current and future integration of the vendor.
  required final pulumi.Input<bool> appliesToAllIntegrations,

  /// Asset class this finding type applies to (PascalCase, e.g. GoogleWorkspaceFile)
  required final pulumi.Input<String> assetClass,

  /// Canonical vendor enum for the platform whose assets this finding type evaluates.
  /// Available values: "ANTHROPIC", "AWS", "BITBUCKET", "BOX", "CONFLUENCE", "DROPBOX", "GITHUB", "GOOGLE*CLOUD*PLATFORM", "GOOGLE_WORKSPACE", "JIRA", "MICROSOFT", "OPENAI", "SALESFORCE", "SERVICENOW", "SLACK", "ZOOM".
  required final pulumi.Input<String> assetVendor,

  /// Human-readable description of the finding type. Cannot be empty. Maximum 4096 characters.
  required final pulumi.Input<String> description,

  /// Rego expression body for the policy. `package cloudflare.casb.custom` and `import rego.v1` are added automatically. Do not include package or import declarations. This field cannot be changed after creation. Maximum 4096 characters.
  required final pulumi.Input<String> expression,

  /// Required and non-empty when applies*to*all_integrations is false; omit when it is true.
  final pulumi.Input<List<String>?>? integrationIds,

  /// Human-readable name for the finding type. Maximum 256 characters.
  required final pulumi.Input<String> name,

  /// Default severity used when no integration-specific severity override exists.
  /// Available values: "Critical", "High", "Medium", "Low".
  required final pulumi.Input<String> severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'appliesToAllIntegrations': appliesToAllIntegrations,
      'assetClass': assetClass,
      'assetVendor': assetVendor,
      'description': description,
      'expression': expression,
      'integrationIds': ?integrationIds,
      'name': name,
      'severity': severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      appliesToAllIntegrations: pulumi.decodeInput(
        map['appliesToAllIntegrations'],
        pulumi.decodeBool,
      ),
      assetClass: pulumi.decodeInput(map['assetClass'], pulumi.decodeString),
      assetVendor: pulumi.decodeInput(map['assetVendor'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      integrationIds: pulumi.decodeOptionalInput(
        map['integrationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
    );
  }
}
