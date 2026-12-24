// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GovernedServiceItem Properties
class const GovernedServiceItemResponse({
  /// Initiative enforcement (Enabled or Disabled).
  final pulumi.Input<String?>? enforcement,

  /// Initiatives associated with this service.
  required final pulumi.Input<List<String>> initiatives,

  /// Governance option for this service (Allow, Deny, ExceptionOnly, or NotApplicable).
  final pulumi.Input<String?>? option,

  /// Enforcement mode for policy. AuditOnly, Enforce, or None.
  final pulumi.Input<String?>? policyAction,

  /// Service ID
  required final pulumi.Input<String> serviceId,

  /// Service name.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforcement': ?enforcement,
      'initiatives': initiatives,
      'option': ?option,
      'policyAction': ?policyAction,
      'serviceId': serviceId,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcement: pulumi.decodeOptionalInput(
        map['enforcement'],
        pulumi.decodeString,
      ),
      initiatives: pulumi.decodeInput(
        map['initiatives'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      option: pulumi.decodeOptionalInput(map['option'], pulumi.decodeString),
      policyAction: pulumi.decodeOptionalInput(
        map['policyAction'],
        pulumi.decodeString,
      ),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
