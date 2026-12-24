// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyGrantPrincipalDomainUnit({
  /// Filter to grant access to all domain units. Empty block.
  final pulumi.Input<Map<String, dynamic>?>? allDomainUnitsGrantFilter,

  /// Designation of the domain unit principal. Valid values: `OWNER`.
  required final pulumi.Input<String> domainUnitDesignation,

  /// Identifier of the domain unit.
  final pulumi.Input<String?>? domainUnitIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allDomainUnitsGrantFilter': ?allDomainUnitsGrantFilter,
      'domainUnitDesignation': domainUnitDesignation,
      'domainUnitIdentifier': ?domainUnitIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allDomainUnitsGrantFilter: pulumi.decodeOptionalInput(
        map['allDomainUnitsGrantFilter'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      domainUnitDesignation: pulumi.decodeInput(
        map['domainUnitDesignation'],
        pulumi.decodeString,
      ),
      domainUnitIdentifier: pulumi.decodeOptionalInput(
        map['domainUnitIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
