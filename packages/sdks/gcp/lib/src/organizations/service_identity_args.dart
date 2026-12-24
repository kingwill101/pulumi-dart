// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_service_identity_service_identity_args_doc}
/// The set of arguments for ServiceIdentity.
/// {@endtemplate}
/// {@macro pulumi_organizations_service_identity_service_identity_args_doc}
class const ServiceIdentityArgs({
  /// The organization in which the resource belongs.
  required final pulumi.Input<String> organization,

  /// The service to generate identity for.
  ///
  /// - - -
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'organization': organization, 'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
