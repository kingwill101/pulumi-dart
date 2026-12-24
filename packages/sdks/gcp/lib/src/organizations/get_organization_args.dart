// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_organization_get_organization_args_doc}
/// Arguments for getOrganization.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_organization_get_organization_args_doc}
class const GetOrganizationArgs({
  /// The domain name of the Organization.
  ///
  /// &gt; **NOTE:** One of `organization` or `domain` must be specified.
  final pulumi.Input<String?>? domain,

  /// The Organization's numeric ID, including an optional `organizations/` prefix.
  final pulumi.Input<String?>? organization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': ?domain, 'organization': ?organization};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
    );
  }
}
