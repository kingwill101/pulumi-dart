// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyGrantPrincipalProjectDomainUnitFilter({
  /// Identifier of the domain unit for filtering.
  required final pulumi.Input<String> domainUnit,

  /// Whether to include child domain units in the filter.
  final pulumi.Input<bool?>? includeChildDomainUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainUnit': domainUnit,
      'includeChildDomainUnits': ?includeChildDomainUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainUnit: pulumi.decodeInput(map['domainUnit'], pulumi.decodeString),
      includeChildDomainUnits: pulumi.decodeOptionalInput(
        map['includeChildDomainUnits'],
        pulumi.decodeBool,
      ),
    );
  }
}
