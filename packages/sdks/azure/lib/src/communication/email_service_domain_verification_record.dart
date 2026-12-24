// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_service_domain_verification_record_dkim.dart';
import 'email_service_domain_verification_record_dkim2.dart';
import 'email_service_domain_verification_record_dmarc.dart';
import 'email_service_domain_verification_record_domain.dart';
import 'email_service_domain_verification_record_spf.dart';

class const EmailServiceDomainVerificationRecord({
  /// (Optional) An `dkim2` block as defined below.
  final pulumi.Input<List<EmailServiceDomainVerificationRecordDkim2>?>? dkim2s,

  /// (Optional) An `dkim` block as defined below.
  final pulumi.Input<List<EmailServiceDomainVerificationRecordDkim>?>? dkims,

  /// (Optional) An `dmarc` block as defined below.
  final pulumi.Input<List<EmailServiceDomainVerificationRecordDmarc>?>? dmarcs,

  /// (Optional) An `domain` block as defined below.
  final pulumi.Input<List<EmailServiceDomainVerificationRecordDomain>?>?
  domains,

  /// (Optional) An `spf` block as defined below.
  final pulumi.Input<List<EmailServiceDomainVerificationRecordSpf>?>? spfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dkim2s':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailServiceDomainVerificationRecordDkim2>,
            List<Map<String, dynamic>>
          >(
            dkim2s,
            (value) =>
                pulumi.Input.encodeList<
                  EmailServiceDomainVerificationRecordDkim2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dkims':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailServiceDomainVerificationRecordDkim>,
            List<Map<String, dynamic>>
          >(
            dkims,
            (value) =>
                pulumi.Input.encodeList<
                  EmailServiceDomainVerificationRecordDkim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dmarcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailServiceDomainVerificationRecordDmarc>,
            List<Map<String, dynamic>>
          >(
            dmarcs,
            (value) =>
                pulumi.Input.encodeList<
                  EmailServiceDomainVerificationRecordDmarc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domains':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailServiceDomainVerificationRecordDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  EmailServiceDomainVerificationRecordDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spfs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailServiceDomainVerificationRecordSpf>,
            List<Map<String, dynamic>>
          >(
            spfs,
            (value) =>
                pulumi.Input.encodeList<
                  EmailServiceDomainVerificationRecordSpf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dkim2s: pulumi.decodeOptionalInput(
        map['dkim2s'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailServiceDomainVerificationRecordDkim2.fromMap,
        ),
      ),
      dkims: pulumi.decodeOptionalInput(
        map['dkims'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailServiceDomainVerificationRecordDkim.fromMap,
        ),
      ),
      dmarcs: pulumi.decodeOptionalInput(
        map['dmarcs'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailServiceDomainVerificationRecordDmarc.fromMap,
        ),
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailServiceDomainVerificationRecordDomain.fromMap,
        ),
      ),
      spfs: pulumi.decodeOptionalInput(
        map['spfs'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailServiceDomainVerificationRecordSpf.fromMap,
        ),
      ),
    );
  }
}
