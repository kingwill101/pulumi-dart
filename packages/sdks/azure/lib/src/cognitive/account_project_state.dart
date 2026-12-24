// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_project_identity.dart';

/// Input properties used for looking up and filtering AccountProject resources.
class const AccountProjectState({
  /// The ID of the Cognitive Account where the Project should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? cognitiveAccountId,

  /// Whether this project is the default project for the Cognitive Account.
  final pulumi.Input<bool?>? default_,

  /// A description of the Cognitive Account Project.
  final pulumi.Input<String?>? description,

  /// The display name of the Cognitive Account Project.
  final pulumi.Input<String?>? displayName,

  /// A mapping of endpoint names to endpoint URLs for the project.
  final pulumi.Input<Map<String, String>?>? endpoints,

  /// An `identity` block as defined below.
  final pulumi.Input<AccountProjectIdentity?>? identity,

  /// The Azure Region where the Cognitive Account Project should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Cognitive Account Project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cognitiveAccountId': ?cognitiveAccountId,
      'default': ?default_,
      'description': ?description,
      'displayName': ?displayName,
      'endpoints': ?endpoints,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AccountProjectIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cognitiveAccountId: pulumi.decodeOptionalInput(
        map['cognitiveAccountId'],
        pulumi.decodeString,
      ),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AccountProjectIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
