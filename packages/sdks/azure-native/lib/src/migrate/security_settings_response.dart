// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Security settings.
class const SecuritySettingsResponse({
  /// Physical servers per administrator.
  required final pulumi.Input<double> serverSecurityCostPerServerPerYear,

  /// Virtual machines per administrator.
  required final pulumi.Input<double> sqlServerSecurityCostPerServerPerYear,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverSecurityCostPerServerPerYear': serverSecurityCostPerServerPerYear,
      'sqlServerSecurityCostPerServerPerYear':
          sqlServerSecurityCostPerServerPerYear,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverSecurityCostPerServerPerYear: pulumi.decodeInput(
        map['serverSecurityCostPerServerPerYear'],
        pulumi.decodeNumber,
      ),
      sqlServerSecurityCostPerServerPerYear: pulumi.decodeInput(
        map['sqlServerSecurityCostPerServerPerYear'],
        pulumi.decodeNumber,
      ),
    );
  }
}
