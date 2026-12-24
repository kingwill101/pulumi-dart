// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of SQL Server License.
class const SqlServerLicensePropertiesResponse({
  /// The activation state of the license.
  required final pulumi.Input<String> activationState,

  /// SQL Server license type.
  required final pulumi.Input<String> billingPlan,

  /// The timestamp of the most recent activation of the SqlServerLicense.
  required final pulumi.Input<String> lastActivatedAt,

  /// The timestamp of the most recent deactivation of the SqlServerLicense.
  required final pulumi.Input<String> lastDeactivatedAt,

  /// This property represents the choice between SQL Server Core and ESU licenses.
  required final pulumi.Input<String> licenseCategory,

  /// The number of total cores of the license covers.
  required final pulumi.Input<int> physicalCores,

  /// The Azure scope to which the license will apply.
  required final pulumi.Input<String> scopeType,

  /// The tenantId the SQL Server license resource subscription resides in.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationState': activationState,
      'billingPlan': billingPlan,
      'lastActivatedAt': lastActivatedAt,
      'lastDeactivatedAt': lastDeactivatedAt,
      'licenseCategory': licenseCategory,
      'physicalCores': physicalCores,
      'scopeType': scopeType,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationState: pulumi.decodeInput(
        map['activationState'],
        pulumi.decodeString,
      ),
      billingPlan: pulumi.decodeInput(map['billingPlan'], pulumi.decodeString),
      lastActivatedAt: pulumi.decodeInput(
        map['lastActivatedAt'],
        pulumi.decodeString,
      ),
      lastDeactivatedAt: pulumi.decodeInput(
        map['lastDeactivatedAt'],
        pulumi.decodeString,
      ),
      licenseCategory: pulumi.decodeInput(
        map['licenseCategory'],
        pulumi.decodeString,
      ),
      physicalCores: pulumi.decodeInput(map['physicalCores'], pulumi.decodeInt),
      scopeType: pulumi.decodeInput(map['scopeType'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
