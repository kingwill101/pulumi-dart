// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyGrantDetailOverrideDomainUnitOwners({
  /// Whether to include child domain units.
  final pulumi.Input<bool?>? includeChildDomainUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeChildDomainUnits': ?includeChildDomainUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeChildDomainUnits: pulumi.decodeOptionalInput(
        map['includeChildDomainUnits'],
        pulumi.decodeBool,
      ),
    );
  }
}
