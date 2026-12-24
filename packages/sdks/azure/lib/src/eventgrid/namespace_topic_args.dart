// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_namespace_topic_namespace_topic_args_doc}
/// The set of arguments for NamespaceTopic.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_namespace_topic_namespace_topic_args_doc}
class const NamespaceTopicArgs({
  /// Event retention for the namespace topic expressed in days. Defaults to `7`.
  final pulumi.Input<int?>? eventRetentionInDays,

  /// The ID of the Event Grid Namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventgridNamespaceId,

  /// The name which should be used for this Event Grid Namespace Topic. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventRetentionInDays': ?eventRetentionInDays,
      'eventgridNamespaceId': eventgridNamespaceId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventRetentionInDays: pulumi.decodeOptionalInput(
        map['eventRetentionInDays'],
        pulumi.decodeInt,
      ),
      eventgridNamespaceId: pulumi.decodeInput(
        map['eventgridNamespaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
