// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_service_domain_verification_record.dart';

/// Input properties used for looking up and filtering EmailServiceDomain resources.
class const EmailServiceDomainState({
  /// Describes how a Domains resource is being managed. Possible values are `AzureManaged`, `CustomerManaged`, `CustomerManagedInExchangeOnline`. Changing this forces a new Email Communication Service to be created.
  final pulumi.Input<String?>? domainManagement,

  /// The resource ID of the Email Communication Service where the Domain belongs to. Changing this forces a new Email Communication Service to be created.
  final pulumi.Input<String?>? emailServiceId,

  /// P2 sender domain that is displayed to the email recipients [RFC 5322].
  final pulumi.Input<String?>? fromSenderDomain,

  /// P1 sender domain that is present on the email envelope [RFC 5321].
  final pulumi.Input<String?>? mailFromSenderDomain,

  /// The name of the Email Communication Service resource. If `domainManagement` is `AzureManaged`, the name must be `AzureManagedDomain`. Changing this forces a new Email Communication Service to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the Email Communication Service.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Describes user engagement tracking is enabled or disabled. Defaults to `false`.
  final pulumi.Input<bool?>? userEngagementTrackingEnabled,

  /// (Optional) An `verificationRecords` block as defined below.
  final pulumi.Input<List<EmailServiceDomainVerificationRecord>?>?
  verificationRecords,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainManagement': ?domainManagement,
      'emailServiceId': ?emailServiceId,
      'fromSenderDomain': ?fromSenderDomain,
      'mailFromSenderDomain': ?mailFromSenderDomain,
      'name': ?name,
      'tags': ?tags,
      'userEngagementTrackingEnabled': ?userEngagementTrackingEnabled,
      'verificationRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailServiceDomainVerificationRecord>,
            List<Map<String, dynamic>>
          >(
            verificationRecords,
            (value) =>
                pulumi.Input.encodeList<
                  EmailServiceDomainVerificationRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainManagement: pulumi.decodeOptionalInput(
        map['domainManagement'],
        pulumi.decodeString,
      ),
      emailServiceId: pulumi.decodeOptionalInput(
        map['emailServiceId'],
        pulumi.decodeString,
      ),
      fromSenderDomain: pulumi.decodeOptionalInput(
        map['fromSenderDomain'],
        pulumi.decodeString,
      ),
      mailFromSenderDomain: pulumi.decodeOptionalInput(
        map['mailFromSenderDomain'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userEngagementTrackingEnabled: pulumi.decodeOptionalInput(
        map['userEngagementTrackingEnabled'],
        pulumi.decodeBool,
      ),
      verificationRecords: pulumi.decodeOptionalInput(
        map['verificationRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailServiceDomainVerificationRecord.fromMap,
        ),
      ),
    );
  }
}
