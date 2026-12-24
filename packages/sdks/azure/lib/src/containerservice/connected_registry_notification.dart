// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectedRegistryNotification({
  /// The action of the artifact that wants to be subscribed for the Connected Registry. Possible values are `push`, `delete` and `*` (i.e. any).
  required final pulumi.Input<String> action,

  /// The digest of the artifact that wants to be subscribed for the Connected Registry.
  ///
  /// &gt; **Note:** One of either `tag` or `digest` can be specified.
  final pulumi.Input<String?>? digest,

  /// The name of the artifact that wants to be subscribed for the Connected Registry.
  required final pulumi.Input<String> name,

  /// The tag of the artifact that wants to be subscribed for the Connected Registry.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'digest': ?digest,
      'name': name,
      'tag': ?tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
