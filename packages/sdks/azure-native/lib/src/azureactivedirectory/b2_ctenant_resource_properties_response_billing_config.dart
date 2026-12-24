// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The billing configuration for the tenant.
class const B2CTenantResourcePropertiesResponseBillingConfig({
  /// The type of billing. Will be MAU for all new customers. If 'Auths', it can be updated to 'MAU'. Cannot be changed if value is 'MAU'. Learn more about Azure AD B2C billing at [aka.ms/b2cBilling](https://aka.ms/b2cbilling).
  final pulumi.Input<String?>? billingType,

  /// The data from which the billing type took effect
  required final pulumi.Input<String> effectiveStartDateUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingType': ?billingType,
      'effectiveStartDateUtc': effectiveStartDateUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingType: pulumi.decodeOptionalInput(
        map['billingType'],
        pulumi.decodeString,
      ),
      effectiveStartDateUtc: pulumi.decodeInput(
        map['effectiveStartDateUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
