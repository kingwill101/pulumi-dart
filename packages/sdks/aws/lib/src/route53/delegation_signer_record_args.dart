// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delegation_signer_record_signing_attributes.dart';
import 'delegation_signer_record_timeouts.dart';

/// {@template pulumi_route53_domains_delegation_signer_record_delegation_signer_record_args_doc}
/// The set of arguments for DelegationSignerRecord.
/// {@endtemplate}
/// {@macro pulumi_route53_domains_delegation_signer_record_delegation_signer_record_args_doc}
class const DelegationSignerRecordArgs({
  /// The name of the domain that will have its parent DNS zone updated with the Delegation Signer record.
  required final pulumi.Input<String> domainName,

  /// The information about a key, including the algorithm, public key-value, and flags.
  required final pulumi.Input<DelegationSignerRecordSigningAttributes>
  signingAttributes,
  final pulumi.Input<DelegationSignerRecordTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'signingAttributes':
          pulumi.Input.mapInputValue<
            DelegationSignerRecordSigningAttributes,
            Map<String, dynamic>
          >(signingAttributes, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DelegationSignerRecordTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      signingAttributes: pulumi.decodeObjectInput(
        map['signingAttributes'],
        DelegationSignerRecordSigningAttributes.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DelegationSignerRecordTimeouts.fromMap,
      ),
    );
  }
}
