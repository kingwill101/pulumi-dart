// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU properties of the Azure AD for customers tenant. Learn more about Azure AD for customers billing at [https://aka.ms/ciambilling](https://aka.ms/ciambilling).
class const CIAMResourceSKU({
  /// The name of the SKU for the tenant.
  required final pulumi.Input<dynamic> name,

  /// The tier of the tenant.
  required final pulumi.Input<dynamic> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'tier': tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], (value) => value),
      tier: pulumi.decodeInput(map['tier'], (value) => value),
    );
  }
}
