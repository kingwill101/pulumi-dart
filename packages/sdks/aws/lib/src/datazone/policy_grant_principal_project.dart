// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_grant_principal_project_domain_unit_filter.dart';

class const PolicyGrantPrincipalProject({
  /// Filter for domain unit scoping. See `domainUnitFilter` Block below.
  final pulumi.Input<PolicyGrantPrincipalProjectDomainUnitFilter?>?
  domainUnitFilter,

  /// Designation of the project principal. Valid values: `CONTRIBUTOR`, `OWNER`, `PROJECT_CATALOG_STEWARD`.
  required final pulumi.Input<String> projectDesignation,

  /// Identifier of the project.
  final pulumi.Input<String?>? projectIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainUnitFilter':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantPrincipalProjectDomainUnitFilter,
            Map<String, dynamic>
          >(domainUnitFilter, (value) => value.toMap()),
      'projectDesignation': projectDesignation,
      'projectIdentifier': ?projectIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainUnitFilter: pulumi.decodeOptionalObjectInput(
        map['domainUnitFilter'],
        PolicyGrantPrincipalProjectDomainUnitFilter.fromMap,
      ),
      projectDesignation: pulumi.decodeInput(
        map['projectDesignation'],
        pulumi.decodeString,
      ),
      projectIdentifier: pulumi.decodeOptionalInput(
        map['projectIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
