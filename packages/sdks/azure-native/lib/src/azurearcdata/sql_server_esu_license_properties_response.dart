// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of SQL Server ESU license.
class const SqlServerEsuLicensePropertiesResponse({
  /// The timestamp of the activation of the SqlServerEsuLicense in ISO 8601 date-time format.
  required final pulumi.Input<String> activatedAt,

  /// The activation state of the license.
  required final pulumi.Input<String> activationState,

  /// SQL Server ESU license type.
  required final pulumi.Input<String> billingPlan,

  /// The number of total cores of the license covers.
  required final pulumi.Input<int> physicalCores,

  /// The Azure scope to which the license will apply.
  required final pulumi.Input<String> scopeType,

  /// The tenantId the SQL Server ESU license resource subscription resides in.
  required final pulumi.Input<String> tenantId,

  /// The timestamp of the termination of the SqlServerEsuLicense in ISO 8601 date-time format.
  required final pulumi.Input<String> terminatedAt,

  /// The unique ID of this license. This is a GUID-formatted string (e.g. 00000000-0000-0000-0000-000000000000).
  required final pulumi.Input<String> uniqueId,

  /// The SQL Server version the license covers.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedAt': activatedAt,
      'activationState': activationState,
      'billingPlan': billingPlan,
      'physicalCores': physicalCores,
      'scopeType': scopeType,
      'tenantId': tenantId,
      'terminatedAt': terminatedAt,
      'uniqueId': uniqueId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activatedAt: pulumi.decodeInput(map['activatedAt'], pulumi.decodeString),
      activationState: pulumi.decodeInput(
        map['activationState'],
        pulumi.decodeString,
      ),
      billingPlan: pulumi.decodeInput(map['billingPlan'], pulumi.decodeString),
      physicalCores: pulumi.decodeInput(map['physicalCores'], pulumi.decodeInt),
      scopeType: pulumi.decodeInput(map['scopeType'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      terminatedAt: pulumi.decodeInput(
        map['terminatedAt'],
        pulumi.decodeString,
      ),
      uniqueId: pulumi.decodeInput(map['uniqueId'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
