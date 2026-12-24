// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber.dart';

/// Properties of pipeline
class const PipelineProperties({
  /// Display name of this pipeline
  final pulumi.Input<String?>? displayName,

  /// The flow types allowed for this pipeline
  final pulumi.Input<List<dynamic>?>? flowTypes,

  /// The policies for this pipeline
  final pulumi.Input<List<String>?>? policies,

  /// Remote cloud of the data to be transferred or received
  required final pulumi.Input<String> remoteCloud,

  /// Subscribers of this resource
  final pulumi.Input<List<Subscriber>?>? subscribers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'flowTypes': ?flowTypes,
      'policies': ?policies,
      'remoteCloud': remoteCloud,
      'subscribers':
          ?pulumi.Input.mapOptionalInputValue<
            List<Subscriber>,
            List<Map<String, dynamic>>
          >(
            subscribers,
            (value) =>
                pulumi.Input.encodeList<Subscriber, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      flowTypes: pulumi.decodeOptionalInput(
        map['flowTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remoteCloud: pulumi.decodeInput(map['remoteCloud'], pulumi.decodeString),
      subscribers: pulumi.decodeOptionalInput(
        map['subscribers'],
        (value) => pulumi.decodeObjectList(value, Subscriber.fromMap),
      ),
    );
  }
}
