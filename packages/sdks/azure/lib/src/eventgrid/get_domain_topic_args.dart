// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_domain_topic_get_domain_topic_args_doc}
/// Arguments for getDomainTopic.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_domain_topic_get_domain_topic_args_doc}
class const GetDomainTopicArgs({
  /// The name of the EventGrid Domain Topic domain.
  required final pulumi.Input<String> domainName,

  /// The name of the EventGrid Domain Topic resource.
  required final pulumi.Input<String> name,

  /// The name of the resource group in which the EventGrid Domain Topic exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
