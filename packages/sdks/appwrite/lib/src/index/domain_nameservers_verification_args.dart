import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_nameservers_verification_timeouts.dart';

/// {@template pulumi_index_domain_nameservers_verification_domain_nameservers_verification_args_doc}
/// The set of arguments for DomainNameserversVerification.
/// {@endtemplate}
/// {@macro pulumi_index_domain_nameservers_verification_domain_nameservers_verification_args_doc}
class const DomainNameserversVerificationArgs({
  /// The ID of the domain to verify. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainId,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,
  final pulumi.Input<DomainNameserversVerificationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainId': domainId,
      'organizationId': ?organizationId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DomainNameserversVerificationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DomainNameserversVerificationTimeouts.fromMap,
      ),
    );
  }
}
