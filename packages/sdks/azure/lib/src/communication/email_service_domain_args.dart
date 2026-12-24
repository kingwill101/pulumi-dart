// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_email_service_domain_email_service_domain_args_doc}
/// The set of arguments for EmailServiceDomain.
/// {@endtemplate}
/// {@macro pulumi_communication_email_service_domain_email_service_domain_args_doc}
class const EmailServiceDomainArgs({
  /// Describes how a Domains resource is being managed. Possible values are `AzureManaged`, `CustomerManaged`, `CustomerManagedInExchangeOnline`. Changing this forces a new Email Communication Service to be created.
  required final pulumi.Input<String> domainManagement,

  /// The resource ID of the Email Communication Service where the Domain belongs to. Changing this forces a new Email Communication Service to be created.
  required final pulumi.Input<String> emailServiceId,

  /// The name of the Email Communication Service resource. If `domainManagement` is `AzureManaged`, the name must be `AzureManagedDomain`. Changing this forces a new Email Communication Service to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the Email Communication Service.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Describes user engagement tracking is enabled or disabled. Defaults to `false`.
  final pulumi.Input<bool?>? userEngagementTrackingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainManagement': domainManagement,
      'emailServiceId': emailServiceId,
      'name': ?name,
      'tags': ?tags,
      'userEngagementTrackingEnabled': ?userEngagementTrackingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainManagement: pulumi.decodeInput(
        map['domainManagement'],
        pulumi.decodeString,
      ),
      emailServiceId: pulumi.decodeInput(
        map['emailServiceId'],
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
    );
  }
}
