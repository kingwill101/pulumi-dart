// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GovernedServiceItem Properties
class const GovernedServiceItem({
  /// Initiative enforcement (Enabled or Disabled).
  final pulumi.Input<dynamic>? enforcement,

  /// Governance option for this service (Allow, Deny, ExceptionOnly, or NotApplicable).
  final pulumi.Input<dynamic>? option,

  /// Enforcement mode for policy. AuditOnly, Enforce, or None.
  final pulumi.Input<dynamic>? policyAction,

  /// Service ID
  required final pulumi.Input<dynamic> serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforcement': ?enforcement,
      'option': ?option,
      'policyAction': ?policyAction,
      'serviceId': serviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcement: pulumi.decodeOptionalInput(
        map['enforcement'],
        (value) => value,
      ),
      option: pulumi.decodeOptionalInput(map['option'], (value) => value),
      policyAction: pulumi.decodeOptionalInput(
        map['policyAction'],
        (value) => value,
      ),
      serviceId: pulumi.decodeInput(map['serviceId'], (value) => value),
    );
  }
}
