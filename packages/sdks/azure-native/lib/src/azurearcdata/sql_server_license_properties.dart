// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of SQL Server License.
class const SqlServerLicenseProperties({
  /// The activation state of the license.
  required final pulumi.Input<dynamic> activationState,

  /// SQL Server license type.
  required final pulumi.Input<dynamic> billingPlan,

  /// This property represents the choice between SQL Server Core and ESU licenses.
  required final pulumi.Input<dynamic> licenseCategory,

  /// The number of total cores of the license covers.
  required final pulumi.Input<int> physicalCores,

  /// The Azure scope to which the license will apply.
  required final pulumi.Input<dynamic> scopeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationState': activationState,
      'billingPlan': billingPlan,
      'licenseCategory': licenseCategory,
      'physicalCores': physicalCores,
      'scopeType': scopeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationState: pulumi.decodeInput(
        map['activationState'],
        (value) => value,
      ),
      billingPlan: pulumi.decodeInput(map['billingPlan'], (value) => value),
      licenseCategory: pulumi.decodeInput(
        map['licenseCategory'],
        (value) => value,
      ),
      physicalCores: pulumi.decodeInput(map['physicalCores'], pulumi.decodeInt),
      scopeType: pulumi.decodeInput(map['scopeType'], (value) => value),
    );
  }
}
