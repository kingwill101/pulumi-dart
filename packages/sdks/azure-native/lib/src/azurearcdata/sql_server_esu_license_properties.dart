// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of SQL Server ESU license.
class const SqlServerEsuLicenseProperties({
  /// The activation state of the license.
  required final pulumi.Input<dynamic> activationState,

  /// SQL Server ESU license type.
  required final pulumi.Input<dynamic> billingPlan,

  /// The number of total cores of the license covers.
  required final pulumi.Input<int> physicalCores,

  /// The Azure scope to which the license will apply.
  required final pulumi.Input<dynamic> scopeType,

  /// The SQL Server version the license covers.
  required final pulumi.Input<dynamic> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationState': activationState,
      'billingPlan': billingPlan,
      'physicalCores': physicalCores,
      'scopeType': scopeType,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationState: pulumi.decodeInput(
        map['activationState'],
        (value) => value,
      ),
      billingPlan: pulumi.decodeInput(map['billingPlan'], (value) => value),
      physicalCores: pulumi.decodeInput(map['physicalCores'], pulumi.decodeInt),
      scopeType: pulumi.decodeInput(map['scopeType'], (value) => value),
      version: pulumi.decodeInput(map['version'], (value) => value),
    );
  }
}
