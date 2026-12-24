// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_subscription_subscription_args_doc}
/// The set of arguments for Subscription.
/// {@endtemplate}
/// {@macro pulumi_index_subscription_subscription_args_doc}
class const SubscriptionArgs({
  /// The connection string to the publisher. It should follow the [keyword/value format](https://www.postgresql.org/docs/current/libpq-connect.html#LIBPQ-CONNSTRING)
  required final pulumi.Input<String> conninfo,

  /// Specifies whether the command should create the replication slot on the publisher. Default behavior is true
  final pulumi.Input<bool?>? createSlot,

  /// Which database to create the subscription on. Defaults to provider database.
  final pulumi.Input<String?>? database,

  /// The name of the publication.
  final pulumi.Input<String?>? name,

  /// Names of the publications on the publisher to subscribe to
  required final pulumi.Input<List<String>> publications,

  /// Name of the replication slot to use. The default behavior is to use the name of the subscription for the slot name
  final pulumi.Input<String?>? slotName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conninfo': conninfo,
      'createSlot': ?createSlot,
      'database': ?database,
      'name': ?name,
      'publications': publications,
      'slotName': ?slotName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conninfo: pulumi.decodeInput(map['conninfo'], pulumi.decodeString),
      createSlot: pulumi.decodeOptionalInput(
        map['createSlot'],
        pulumi.decodeBool,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publications: pulumi.decodeInput(
        map['publications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slotName: pulumi.decodeOptionalInput(
        map['slotName'],
        pulumi.decodeString,
      ),
    );
  }
}
