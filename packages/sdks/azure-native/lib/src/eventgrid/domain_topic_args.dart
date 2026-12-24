// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_domain_topic_args_doc}
/// The set of arguments for DomainTopic.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_domain_topic_args_doc}
class const DomainTopicArgs({
  /// Name of the domain.
  required final pulumi.Input<String> domainName,

  /// Name of the domain topic.
  final pulumi.Input<String?>? domainTopicName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'domainTopicName': ?domainTopicName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainTopicName: pulumi.decodeOptionalInput(
        map['domainTopicName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
