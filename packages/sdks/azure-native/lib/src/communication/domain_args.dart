// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_domain_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_communication_domain_args_doc}
class const DomainArgs({
  /// Describes how a Domains resource is being managed.
  required final pulumi.Input<dynamic> domainManagement,

  /// The name of the Domains resource.
  final pulumi.Input<String?>? domainName,

  /// The name of the EmailService resource.
  required final pulumi.Input<String> emailServiceName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Describes whether user engagement tracking is enabled or disabled.
  final pulumi.Input<dynamic>? userEngagementTracking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainManagement': domainManagement,
      'domainName': ?domainName,
      'emailServiceName': emailServiceName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'userEngagementTracking': ?userEngagementTracking,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainManagement: pulumi.decodeInput(
        map['domainManagement'],
        (value) => value,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      emailServiceName: pulumi.decodeInput(
        map['emailServiceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userEngagementTracking: pulumi.decodeOptionalInput(
        map['userEngagementTracking'],
        (value) => value,
      ),
    );
  }
}
