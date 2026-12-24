// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delegation_signer_record_signing_attributes.dart';
import 'delegation_signer_record_timeouts.dart';

/// Input properties used for looking up and filtering DelegationSignerRecord resources.
class const DelegationSignerRecordState({
  /// An ID assigned to the created DS record.
  final pulumi.Input<String?>? dnssecKeyId,

  /// The name of the domain that will have its parent DNS zone updated with the Delegation Signer record.
  final pulumi.Input<String?>? domainName,

  /// The information about a key, including the algorithm, public key-value, and flags.
  final pulumi.Input<DelegationSignerRecordSigningAttributes?>?
  signingAttributes,
  final pulumi.Input<DelegationSignerRecordTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnssecKeyId': ?dnssecKeyId,
      'domainName': ?domainName,
      'signingAttributes':
          ?pulumi.Input.mapOptionalInputValue<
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
      dnssecKeyId: pulumi.decodeOptionalInput(
        map['dnssecKeyId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      signingAttributes: pulumi.decodeOptionalObjectInput(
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
