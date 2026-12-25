import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_nameservers_verification_timeouts.dart';

/// Input properties used for looking up and filtering DomainNameserversVerification resources.
class const DomainNameserversVerificationState({
  /// The ID of the domain to verify. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domainId,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,
  final pulumi.Input<DomainNameserversVerificationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainId': ?domainId,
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
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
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
